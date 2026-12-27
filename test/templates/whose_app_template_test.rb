# frozen_string_literal: true

require "test_helper"
require "rails/generators"
require "rails/generators/rails/app/app_generator"

class WhoseAppTemplateTest < ActiveSupport::TestCase
  TEMPLATE = File.expand_path("../../lib/templates/whose_app_template.rb", __dir__)

  setup { @tmp_dir = Dir.mktmpdir("whose-app-template-") }
  teardown { FileUtils.remove_entry(@tmp_dir) }

  test "takes whose-components from RubyGems" do
    generate_app("--no-auth")

    assert_match(/^gem "whose-components"$/, app_file("Gemfile"))
  end

  test "writes the gems, settings and rules into a new app with sign-in" do
    generate_app("--auth")

    gemfile = app_file("Gemfile")
    assert_includes gemfile, %(gem "haml-rails")
    assert_includes gemfile, %(gem "view_component")
    assert_includes gemfile, %(gem "pagy"\n)
    assert_match(/group :development, :test do.*gem "factory_bot_rails".*gem "faker"/m, gemfile)
    assert_match(/group :development do\n  gem "lookbook"\n  gem "letter_opener"/, gemfile)

    application = app_file("config/application.rb")
    assert_includes application, "g.template_engine :haml"
    assert_includes application, "g.helper false"
    assert_includes application, "g.jbuilder false"
    assert_includes application, "g.system_tests nil"
    assert_includes application, %(g.fixture_replacement :factory_bot, dir: "test/factories")

    assert_match(/^Style\/FrozenStringLiteralComment:\n  Enabled: true\n  EnforcedStyle: always$/, app_file(".rubocop.yml"))
    assert_match(/^  config\.generators\.apply_rubocop_autocorrect_after_generate!$/, app_file("config/environments/development.rb"))

    test_helper = app_file("test/test_helper.rb")
    assert_includes test_helper, "parallelize(workers: :number_of_processors)"
    assert_includes test_helper, "include FactoryBot::Syntax::Methods"
    assert_not_includes test_helper, "fixtures :all"

    assert_not File.exist?(File.join(app_path, "app/assets/stylesheets"))
    assert_path_exists File.join(app_path, "app/views/pwa/manifest.json.erb")

    assert_includes app_file("CLAUDE.md"), "# Demo"
    assert_path_exists File.join(app_path, ".claude/skills/asd-ste100/SKILL.md")
  end

  test "writes its own CI workflow for pull requests with a build job" do
    generate_app("--no-auth")

    assert_match(/^on:\n  pull_request:\n\n/, app_file(".github/workflows/ci.yml"))
    ci = YAML.load(app_file(".github/workflows/ci.yml"))
    assert_equal %w[scan_ruby scan_js lint test system-test build], ci["jobs"].keys
    assert_equal "postgres", ci.dig("jobs", "test", "services", "postgres", "image")
  end

  test "runs only the scanners that the app has" do
    generate_app("--no-auth", "--skip-bundler-audit")

    steps = YAML.load(app_file(".github/workflows/ci.yml")).dig("jobs", "scan_ruby", "steps").map { it["run"] }
    assert_includes steps, "bin/brakeman --no-pager"
    assert_not_includes steps, "bin/bundler-audit"
  end

  test "keeps the CI workflow of Rails for a database other than PostgreSQL" do
    generate_app("--no-auth", "-d", "sqlite3")

    assert_not_includes YAML.load(app_file(".github/workflows/ci.yml"))["jobs"].keys, "build"
  end

  test "writes its own Dependabot settings with grouped updates" do
    generate_app("--no-auth")

    updates = YAML.load(app_file(".github/dependabot.yml"))["updates"]
    assert_equal %w[bundler docker github-actions], updates.map { it["package-ecosystem"] }
    assert_equal %w[production development-test security], updates.first["groups"].keys
    assert_equal %w[ci], updates.last["groups"].keys
  end

  test "leaves Docker out of the Dependabot settings with --skip-docker" do
    generate_app("--no-auth", "--skip-docker")

    assert_equal %w[bundler github-actions], YAML.load(app_file(".github/dependabot.yml"))["updates"].map { it["package-ecosystem"] }
  end

  test "writes no CI files with --skip-ci" do
    generate_app("--no-auth", "--skip-ci")

    assert_not File.exist?(File.join(app_path, ".github"))
  end

  test "sets a version only for rails" do
    generate_app("--auth")

    assert_equal %w[rails], app_file("Gemfile").scan(/^(?:# )?gem "([^"]+)", "/).flatten
  end

  test "adds an executable bin/cred-edit" do
    generate_app("--no-auth")

    assert File.executable?(File.join(app_path, "bin/cred-edit"))
    assert_includes app_file("bin/cred-edit"), "bin/rails credentials:edit --environment"
  end

  test "installs the gem from --component-gem-path and needs no prompt without sign-in" do
    generate_app("--no-auth", "--component-gem-path", "/src/whose-components")

    assert_includes app_file("Gemfile"), %(gem "whose-components", path: "/src/whose-components")
  end

  test "reads a flag value in both forms" do
    assert_equal "/src/gem", flag_value(%w[new demo --component-gem-path /src/gem], "component-gem-path")
    assert_equal "/src/gem", flag_value(%w[new demo --component-gem-path=/src/gem], "component-gem-path")
    assert_nil flag_value(%w[new demo], "component-gem-path")
  end

  test "reads the ref from each form of template URL" do
    base = "https://raw.githubusercontent.com/waywho/whose-components"
    path = "lib/templates/whose_app_template.rb"

    assert_equal "v0.1.0", template_ref("#{base}/v0.1.0/#{path}")
    assert_equal "main", template_ref("#{base}/refs/heads/main/#{path}")
    assert_equal "v0.1.0", template_ref("#{base}/refs/tags/v0.1.0/#{path}")
    assert_nil template_ref("/src/whose-components/#{path}")
  end

  test "names the commands to run by hand when bundling is skipped" do
    output = generate_app("--auth")

    assert_includes output, "bin/rails generate whose:components:install --auth"
    assert_includes output, "bin/rubocop -A"
    assert_includes output, "bin/rails db:create db:migrate"
  end

  test "tells how to add a GitHub remote when bundling is skipped" do
    output = generate_app("--no-auth")

    assert_includes output, %(git commit -m "Initial commit")
    assert_includes output, "https://github.com/new"
    assert_includes output, "git remote add origin git@github.com:<your-account>/demo.git"
    assert_includes output, "git push -u origin main"
  end

  test "leaves sign-in out with --no-auth" do
    output = generate_app("--no-auth")

    assert_includes output, "bin/rails generate whose:components:install, "
  end

  test "reads the root page from the --root flag" do
    assert_equal "pages#home", root_option(%w[new demo --root pages#home])
    assert_equal "landing#show", root_option(%w[new demo --root=landing#show])
    assert_nil root_option(%w[new demo])
    assert_raises(Thor::Error) { root_option(%w[new demo --root pages]) }
  end

  test "adds the root page that --root names, behind sign-in" do
    generate_app("--auth", "--root", "landing#show")

    assert_includes app_file("config/routes.rb"), %(root "landing#show")
    assert_match(/class LandingController < ApplicationController\n  def show; end\nend/, app_file("app/controllers/landing_controller.rb"))
    assert_path_exists File.join(app_path, "app/views/landing/show.html.haml")
    assert_includes app_file("test/controllers/landing_controller_test.rb"), "assert_redirected_to new_session_url"
  end

  test "adds a root page that renders without sign-in" do
    generate_app("--no-auth", "--root=pages#home")

    assert_includes app_file("config/routes.rb"), %(root "pages#home")
    assert_includes app_file("test/controllers/pages_controller_test.rb"), "assert_response :success"
  end

  test "adds no root page without --root" do
    generate_app("--no-auth")

    assert_not_includes app_file("config/routes.rb"), %(\n  root )
    assert_not File.exist?(File.join(app_path, "app/controllers/pages_controller.rb"))
  end

  test "writes config/hosts.yml with --include-hosts" do
    generate_app("--no-auth", "--include-hosts")

    assert_equal({ "test" => { "app" => "www.example.com" }, "development" => { "app" => "demo.localhost" },
                   "staging" => { "app" => nil }, "production" => { "app" => "demo.example.com" } },
                 YAML.load(app_file("config/hosts.yml")))
    assert_includes app_file("config/application.rb"), "config.x.hosts = config_for(:hosts)"
  end

  test "writes no config/hosts.yml without --include-hosts" do
    generate_app("--no-auth")

    assert_not File.exist?(File.join(app_path, "config/hosts.yml"))
    assert_not_includes app_file("config/application.rb"), "config_for(:hosts)"
  end

  private

  def template_ref(url)
    template_methods.whose_template_ref(url)
  end

  def root_option(args)
    template_methods.whose_root_option(args)
  end

  def flag_value(args, name)
    template_methods.whose_flag_value(args, name)
  end

  def template_methods
    source = File.read(TEMPLATE).scan(/^def .*?^end$/m).join("\n")
    Object.new.tap { it.instance_eval(source) }
  end

  def app_path
    File.join(@tmp_dir, "demo")
  end

  def app_file(path)
    File.read(File.join(app_path, path))
  end

  def generate_app(*flags)
    previous_argv = ARGV.dup
    previous_dir = Dir.pwd
    args = [ app_path, "-d", "postgresql", "--css", "tailwind", "--skip-bundle", "--skip-git", *flags, "-m", TEMPLATE ]
    ARGV.replace([ "new", *args ])
    capture_io { Rails::Generators::AppGenerator.start(args) }.first
  ensure
    Dir.chdir(previous_dir)
    ARGV.replace(previous_argv)
  end
end
