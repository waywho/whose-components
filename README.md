# Whose::Components
A Rails engine with Tailwind UI components, a light and dark theme, and email-and-password auth that the gem holds. It also has a `rails new` template that sets up a new app with all of these.

## Usage
Make a new app with the app template:

```bash
rails new myapp -d postgresql --css tailwind -m https://raw.githubusercontent.com/waywho/whose-components/v0.1.0/lib/templates/whose_app_template.rb
```

With all the flags of the template, for an app with sign-in and a home page:

```bash
rails new myapp -d postgresql --css tailwind --auth --root pages#home \
  -m https://raw.githubusercontent.com/waywho/whose-components/v0.1.0/lib/templates/whose_app_template.rb
```

### Short command with ~/.railsrc
`rails new` reads default flags from `~/.railsrc`. To put the database, the CSS and the template URL there, run this once from a checkout of this repo:

```bash
bin/install-railsrc
```

Then make a new app with only the flags of the template:

```bash
rails new myapp --auth --root pages#home
```

- The URL in `~/.railsrc` names the version of your checkout. After a new release, run `git pull` and `bin/install-railsrc` again.
- If `~/.railsrc` has other settings, the script stops. Add `--force` to replace the file.
- Keep `--auth`, `--no-auth`, `--root`, `--include-hosts` and `--component-gem-path` on the command line. The template does not see these flags in `~/.railsrc`.
- To make an app without these defaults, add `--no-rc` to `rails new`.

The URL names a ref: a tag, a branch, or `refs/tags/<tag>` or `refs/heads/<branch>`. The gem and the template files both come from that ref. A branch name that has a slash does not work.

Add `--root pages#home` to make a root page. The template writes the route, the controller, the view and a controller test. Use any `controller#action`, for example `--root landing#show`. With sign-in, the page asks a signed-out visitor to sign in.

If you pass `--skip-bundle`, the template prints the commands that you must run by hand.

The template asks if the app needs sign-in. Add `--auth` or `--no-auth` to answer without the prompt.

Add `--component-gem-path /path/to/whose-components` to install the gem from a local checkout instead of GitHub.

Add `--include-hosts` to write `config/hosts.yml`, with the blocks `test`, `development`, `staging` and `production`. Put each host that the app needs into it, not into the credentials. The template adds `config.x.hosts = config_for(:hosts)`. The app then reads a host with `Rails.configuration.x.hosts.app`. The `staging` block has no values.

The template replaces the GitHub files of `rails new`:

- `.github/workflows/ci.yml` runs on each pull request. It has the jobs of Rails and a `build` job that precompiles the assets with no credential key, as the Docker build does. The template writes this file only for PostgreSQL. With another database, the app keeps the file of Rails.
- `.github/dependabot.yml` checks the gems, the Docker image and the GitHub Actions each week. With `--skip-docker`, it does not check a Docker image. It puts the minor and patch updates of the gems in groups, and all updates of the GitHub Actions in one group.
- With `--skip-ci`, the template writes neither file.

The template adds `bin/cred-edit`. Run `bin/cred-edit production` to edit the credentials of one environment. It reads the key from `config/credentials/<environment>.key` in the main checkout, so it also works in a Git worktree.

## Form layouts
`whose_form_with` takes a `layout:` option. An unknown layout raises `ArgumentError`.

- `:vertical` (default): each label sits above its input, and the fields stack.
- `:horizontal`: each label sits beside its input. On a phone the label moves above.
- `:inline`: the fields and the submit button sit side by side in one row. Labels stay above the inputs. On a phone the row becomes a stack.

```haml
= whose_form_with model: @search, url: search_path, layout: :inline do |f|
  = f.text_field :query
  = f.submit "Search"
```

`whose_form_with` also takes `labels: :placeholder`. Text, email, password and other typed fields and text areas then show the label as the placeholder. Only screen readers see the label. A placeholder that a field sets itself stays. Selects, file fields, checkboxes and toggles keep a visible label. The option works with all three layouts.

```haml
= whose_form_with model: @search, url: search_path, layout: :inline, labels: :placeholder do |f|
  = f.text_field :query, label: "Search"
  = f.submit "Search"
```

## Form fields
The form builder wraps each field in a label, the theme classes, an optional hint and the first error message. Each field takes `label:` and `hint:`.

- Typed fields: `text_field`, `email_field`, `password_field` (with a Show/Hide button), `number_field`, `telephone_field`, `url_field`, `search_field`, `date_field`, `datetime_field`, `datetime_local_field`, `time_field`, `month_field`, `week_field`, `color_field`, `range_field`, `text_area` and `file_field`.
- Choices: `select` and `collection_select`. These take `label:` and `hint:` in the options hash.
- `checkbox` and `toggle` put the label after the input.
- `collection_radio_buttons` renders one group with one label, one hint and one error. A single `radio_button` gets only the radio style, with no label.

```haml
= whose_form_with model: @user do |f|
  = f.collection_radio_buttons :role, [["Editor", "editor"], ["Admin", "admin"]], :last, :first, label: "Role", hint: "Admins can change settings."
```

The error messages are plain English, for example "Enter a value." in place of "can't be blank". The gem sets them under `en.errors.messages` in `config/locales/whose/errors.en.yml`. To change one, set the same key in your app's locale file.

## View helpers
Each component has a view helper. The helper name is the component class name in snake case, without `Whose`. The helper takes the same arguments and block as the component.

- `button_component`, `icon_button_component`, `link_component`, `badge_component`, `card_component`
- `flash_component`, `page_header_component`, `list_component`, `list_row_component`
- `modal_component`, `offcanvas_component`, `tooltip_component`, `dropdown_component`, `combobox_component`
- `nav_component`, `nav_item_component`, `pagination_component`, `skeleton_component`
- `table_component`, `table_row_component`, `message_component`, `collapsible_message_component`, `icon_component`

```erb
<%= card_component do |card| %>
  <% card.with_header { "Title" } %>
  Body
<% end %>
```

`whose_form_with` wraps `form_with` and is not a component.

### Combobox
`combobox_component` is a text field with a list of suggestions. A person can pick an option or type any text. An option can have other words that find it. Other HTML attributes, such as `data:`, go to the input.

```haml
= combobox_component(label: "AI tool", options: ["Claude", ["ChatGPT", ["gpt", "openai"]]], data: { action: "input->guide#show" })
```

The input sends an `input` event when a person types and when a person picks an option.

## Installation
Add the gem to your Gemfile:

```ruby
gem "whose-components", "~> 0.3"
```

Then run:

```bash
bundle install
bin/rails generate whose:components:install
```

The install generator does these things:

- Adds `@import "../builds/tailwind/whose_components.css";` to `app/assets/tailwind/application.css`, after `@import "tailwindcss";`.
- Adds `eagerLoadControllersFrom("whose/controllers", application)` to `app/javascript/controllers/index.js`.
- Replaces `app/views/layouts/application.html.erb` with `app/views/layouts/application.html.haml`. The new layout uses the theme and renders the nav and flash components.

For email-and-password sign-in, add `--auth`:

```bash
bin/rails generate whose:components:install --auth
```

With `--auth`, the generator also does these things:

- Creates the migrations `create_users` and `create_whose_sessions`.
- Creates `app/models/user.rb`, which includes `Whose::Authenticatable`, and `test/factories/users.rb`.
- Adds `include Whose::Authentication` to `ApplicationController`.
- Adds `whose_authentication` to `config/routes.rb`. It defines the routes for `session`, `registration`, `confirmations` and `passwords`.
- Adds a sign-out button to the nav in the layout. Only a signed-in user sees it.

## Auth views
To change the auth views, copy them into your app:

```bash
bin/rails generate whose:components:views
```

The generator copies the folders `sessions`, `registrations`, `confirmations`, `passwords` and `auth_mailer` from the gem to `app/views/whose/`. Your copies replace the views of the gem.

## Auth hooks
The install generator includes `Whose::Authentication` in `ApplicationController`. Override these private methods there to change the behaviour:

| Method | Default |
| --- | --- |
| `after_sign_in_path` | `root_path` of the app, or `"/"` if the app has no root route |
| `after_sign_up_path` | `new_session_path` |
| `after_sign_out_path` | `new_session_path` |
| `sign_up_params` | `params.expect(user: %i[first_name last_name email password password_confirmation])` |
| `after_sign_up(user)` | Does nothing. It runs after a user signs up. |

After sign-in, a user goes back to the page that they first asked for. `after_sign_in_path` applies only when there is no such page.

Every action requires sign-in by default. To make a page public, call `allow_unauthenticated_access` in the controller:

```ruby
class PagesController < ApplicationController
  allow_unauthenticated_access only: :home
end
```

The auth flow never shows whether an email address has an account. Sign-in, sign-up, confirmation resend and password reset give the same status, page and message for a known and an unknown address.

## Theme
The theme tokens are CSS variables with the prefix `--whose-`, defined in `:root`. Dark mode redefines the colour variables under `prefers-color-scheme: dark`. The variables are:

- Colours: `--whose-canvas`, `--whose-surface`, `--whose-subtle`, `--whose-fg`, `--whose-muted`, `--whose-border`, `--whose-accent`, `--whose-on-accent`, `--whose-accent-soft`, `--whose-accent-text`
- Status colours: `--whose-positive`, `--whose-negative`, `--whose-warning` and `--whose-info`, each with a `-soft` variant
- `--whose-field-border`: the edge of an input, a select, a checkbox, a radio button and the secondary button. It is `--whose-border` unless the theme sets it. A theme with a light `--whose-border` sets a darker value here, so that a field edge has 3:1 contrast.
- `--whose-secondary`: the fill of the secondary button. It is `--whose-subtle` unless the theme sets it.
- `--whose-secondary-border`: the edge of the secondary button. It is `--whose-field-border` unless the theme sets it. Set it to `transparent` for a secondary button with no edge.
- `--whose-secondary-hover`: the fill of the secondary button on hover. It is `--whose-accent-soft` unless the theme sets it.
- `--whose-secondary-hover-text`: the text of the secondary button on hover. It is `--whose-accent-text` unless the theme sets it.
- `--whose-secondary-hover-border`: the edge of the secondary button on hover. It is `transparent` unless the theme sets it.
- `--whose-skeleton`: the colour of the `skeleton_component` bars. It is `--whose-border` unless the theme sets it.

- `--whose-box-border`: the edge of a card, a list, a table and a modal. It is `--whose-border` unless the theme sets it.
- `--whose-box-shadow`: the shadow of a card, a list and a table. It is `none` unless the theme sets it.

The default is a border and no shadow. For a shadow and no border, set the two tokens:

```css
:root {
  --whose-box-border: transparent;
  --whose-box-shadow: 0 1px 2px 0 rgb(0 0 0 / 0.05);
}
```

A shadow does not show on a dark page, so give dark mode a border again inside `@media (prefers-color-scheme: dark)`. `--whose-border` stays the colour of the lines inside a box.
- `--whose-radius`
- Fonts: `--whose-font-sans`, `--whose-font-display`

Tailwind has a utility for each token, for example `bg-surface`, `text-fg`, `border-border` and `bg-accent`.

To change a token, set it in `app/assets/tailwind/application.css`, after the import of the gem CSS:

```css
:root {
  --whose-accent: var(--color-teal-600);
  --whose-radius: 0.75rem;
}
```

Dark mode sets its own `--whose-accent`. To change the accent in dark mode too, set it again inside `@media (prefers-color-scheme: dark)`.

## Type and spacing
The base layer sets the heading sizes, so an app view puts no size class on a heading. The components use these sizes:

| Class | Size | Use |
|---|---|---|
| `text-xs` | 12px | badge, tooltip, caption |
| `text-sm` | 14px | form label, input, hint, error, metadata, table column header, code, button |
| `text-base` | 16px | body, table cell, list row title, modal, flash, nav item, input on an iPhone |
| `text-lg` | 18px | `h3` |
| `text-xl` | 20px | `h2`: card title, dialog title |
| `text-2xl` | 24px | `h1`: page title |

Use these spacing steps for `gap`, padding and margin in an app view:

| Step | Size | Use |
|---|---|---|
| `1` | 4px | icon and its text, title and its subtitle, label and its field |
| `2` | 8px | buttons in a row, items in a tight list |
| `4` | 16px | paragraphs and fields in a card, card padding, cards in a list |
| `6` | 24px | cards on a page |
| `8` | 32px | blocks in a section |

## Fonts
The theme has two font roles. Each role is a token and a Tailwind class:

| Token | Class | Use | Weights to load |
|---|---|---|---|
| `--whose-font-sans` | `font-sans` | The page default (Tailwind's `--font-sans`), body text and all components | 400 and 600 |
| `--whose-font-display` | `font-display` | `h1` to `h6` | 600 |

- The body font uses only two weights: 400 (normal) and 600 (`font-semibold`). Buttons, form labels, table column headers, card headers, list row titles and nav items are 600. Badges are 400. No component uses 500 or 700.
- The base layer makes `h1` to `h3` `font-semibold` (600).
- When an app sets `--whose-font-sans` or `--whose-font-display` to a web font, it loads the weights above. If a weight is not loaded, the browser uses a nearby weight or makes a fake bold.
- The gem ships one font file: League Spartan Bold (`leaguespartan-bold.woff2`). Its `@font-face` declares `font-weight: bold` (700). `h1` to `h3` ask for 600, so the browser uses this 700 face.

## Messages
`message_component` shows a message box in the page, with an icon and your text. The message stays until the page changes.

```haml
= message_component(variant: :warning) do
  The app keeps its data in the browser.
```

- `variant:` is `:neutral` (default), `:positive`, `:negative`, `:warning` or `:info`. An unknown variant raises `ArgumentError`.
- The block is the content. With no content, the component renders nothing.
- A `:negative` message has `role="alert"`. The other variants have `role="status"`.
- Use `flash_component` for a toast after an action. Use `message_component` for a message that stays in the page.

`collapsible_message_component` is a message box that opens and closes. It is a `<details>` element, so it needs no JavaScript. The box is closed when the page loads, and it shows only the icon and the title. A click on the title row opens the box and shows the content below the title.

```haml
= collapsible_message_component(title: "Why we ask for your address", variant: :info) do
  The form needs the address of the land.
```

- `title:` is the text in the title row. It is necessary.
- `variant:` takes the same values as `message_component`, with the same colours and icons. An unknown variant raises `ArgumentError`.
- By default, a chevron on the right turns when the box opens.
- Give `expand_label:` to show a text link on the right in place of the chevron, for example `"Show details"`. `collapse_label:` is the text when the box is open, for example `"Hide"`. Without `collapse_label:`, the box shows `expand_label:` in the two states.
- Other HTML attributes go to the `<details>` element. Give `open: true` to show the box open when the page loads.

## Icons
`icon_component` renders a [Phosphor](https://phosphoricons.com) icon as an inline SVG. The icon uses the text color.

```haml
= icon_component("arrow-counter-clockwise")
```

- The first argument is the icon name, such as `"check"` or `"arrow-clockwise"`. The gem has 186 icons in `vendor/icons/`. The Lookbook preview "All icons" shows them. An unknown name raises `ArgumentError`.
- `size:` is `:sm` (16px), `:md` (20px, default) or `:lg` (24px). An unknown size raises `ArgumentError`.
- With no `label:`, the icon has `aria-hidden="true"`.
- Give `label:` when no text and no parent element tells what the icon means. The icon then has `role="img"` and an `aria-label`.
- The component reads each SVG file one time and keeps it in memory. It does not use the asset pipeline.

`icon_button_component` is a square button that shows only an icon.

```haml
= icon_button_component(icon: "trash", label: "Delete", variant: :danger, type: "submit")
```

- `icon:` is the icon name. `label:` is the text for screen readers and the tooltip. The two are necessary.
- `tooltip:` replaces the text of the tooltip, or changes its options. See "Tooltip". `tooltip: nil` removes the tooltip.
- `size:` is `:sm` or `:md` (default). The button is as high as a `button_component` of the same size.
- The other options are the options of `button_component`, such as `variant:`, `href:` and `disabled:`.

## Tooltip
A tooltip shows a short text when the pointer is on an element or the element has the keyboard focus. `button_component` and `icon_button_component` take it as an option:

```haml
= button_component(tooltip: "Save the draft") { "Save" }
= button_component(tooltip: { text: "Save the draft", placement: :right }) { "Save" }
```

The tooltip puts a `<span>` around the button. Give that element the classes for a margin or the position in a row, for example `tooltip: { text: "Save the draft", class: "ml-auto" }`. On an `icon_button_component`, `tooltip: { class: "ml-auto" }` keeps the label as the text.

`tooltip_component` wraps any other component or element. Give the `id` of the tooltip to the element in the block, so that a screen reader reads the text:

```haml
= tooltip_component(text: "Open the settings") do |tooltip|
  = link_component(href: settings_path, aria: { describedby: tooltip.id }) { "Settings" }
```

- `placement:` is `:top` (default), `:bottom`, `:left` or `:right`. An unknown placement raises `ArgumentError`.
- The tooltip uses CSS anchor positioning, so the frame of a table or a list does not cut it off. It needs no JavaScript.

## Pagination
`pagination_component(pagy: @pagy, item_name: "action")` renders `@pagy.info_tag` and `@pagy.series_nav`, so it needs Pagy 43 or later. The gem does not depend on Pagy. Add `gem "pagy", ">= 43"` to your Gemfile.

- The count text is on the left, for example "Displaying 5 actions" or "Displaying actions 21-30 of 95 in total". Give `item_name:` in the singular. Without it, the text says "items".
- The page links are on the right. The component shows them only when there is more than one page.
- An app that cannot use Pagy 43 can use Pagy 9, for example an app with a gem that needs `pagy < 10`. The component then calls the `pagy_info` and `pagy_nav` helpers, so add `include Pagy::Frontend` to `ApplicationHelper`.

## Table
`table_component` is a CSS grid with ARIA table roles. Each `with_header` adds one column. Its `width:` is a grid track, such as `minmax(8rem, 2fr)`, and the default is `auto`. A table with no header raises `ArgumentError`.

```haml
= table_component(id: "actions", pagy: @pagy, item_name: "action", empty: "No actions yet.") do |table|
  - table.with_header "Status"
  - table.with_header "Action", width: "minmax(8rem, 2fr)"
  - table.with_header
  = render @actions
```

```haml
-# locals: (action:)
= table_row_component(id: dom_id(action)) do |row|
  - row.with_cell action.status
  - row.with_cell action.title
  - row.with_cell(class: "text-right") { link_component(href: edit_action_path(action)) { "Edit" } }
```

- The rows are the content of the table. Render each row with `table_row_component`, in the page or alone in a Turbo Stream. A row is a subgrid, so its cells line up with the headers.
- An `auto` column is never narrower than its longest word or its button. When the columns do not fit, the table scrolls sideways. But Chinese text in a cell can break between any two characters, so use `width: "max-content"` for a short Chinese text that must stay on one line.
- In a column with its own minimum, such as `minmax(8rem, 2fr)`, a word in plain text breaks when it does not fit. A badge or a button does not break, so put it in an `auto` column. A `minmax(0, 2fr)` column can shrink to nothing on a phone, and each character then goes on its own line, so give the column a minimum.
- Text with the class `truncate` inside a cell makes an `auto` column as wide as the full text. Use `row.with_cell(class: "min-w-0")` to cut the text off.
- The rows are in an element with the `id` of the table, so `turbo_stream.prepend "actions", action` adds a row.
- With `pagy:`, the table shows a `pagination_component` above the rows and one below them. The one above has the id `actions_pagination`, and the one below has the id `actions_pagination_bottom`. A Turbo Stream can replace each one there.
- `pagination: :top` shows it only above the rows, and `pagination: :bottom` only below. The default is `:both`. An unknown value raises `ArgumentError`.
- `empty:` is the text for a table with no row. CSS shows it, also after a Turbo Stream removes the last row.

## Development
The `docs/` folder holds the docs app. It shows each component in Lookbook, and the gem's tests run against it.

### What you need
- Ruby 4.0.10, the version that CI uses.
- Google Chrome, for the system tests.

### First setup
```bash
git clone git@github.com:waywho/whose-components.git
cd whose-components
bin/setup
```

`bin/setup` installs the gems, builds the Tailwind CSS, prepares the docs app database and then starts `bin/dev`. Add `--skip-server` to stop before the server starts. Add `--reset` to empty the database and load the schema again.

### Run the docs app
```bash
bin/dev
```

This starts the server and the Tailwind watcher on port 3000.

- `http://localhost:3000` is the docs home page.
- `http://localhost:3000/lookbook` shows each component.
- Mail in development opens in the browser with `letter_opener`.

Code in `lib/`, such as the form builder, does not reload. After you change it, run `bin/rails restart` from the repo root in another terminal. It restarts the running server, so you do not need to stop `bin/dev`.

### Run the tests
```bash
bin/rails test                 # The unit, component, controller and integration tests
bin/rails test test/system     # The system tests, in headless Chrome
bin/rubocop -A                 # Style
```

The tests read the built Tailwind CSS. `bin/setup` and `bin/dev` build it. Without `bin/dev`, run `bin/rails app:tailwindcss:build` after you change a class.

### After you pull
Run `bin/setup --skip-server`. It installs new gems, builds the CSS and runs new migrations.

## License
The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
