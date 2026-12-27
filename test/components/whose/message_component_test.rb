# frozen_string_literal: true

require "test_helper"

class Whose::MessageComponentTest < ViewComponent::TestCase
  def test_message_renders_content
    render_inline(Whose::MessageComponent.new) { "The app keeps its data in the browser." }

    assert_selector "div[role='status']", text: "The app keeps its data in the browser."
  end

  def test_message_renders_nothing_without_content
    render_inline(Whose::MessageComponent.new) { " " }

    assert_no_selector "div"
  end

  def test_negative_message_has_alert_role
    render_inline(Whose::MessageComponent.new(variant: :negative)) { "The import failed." }

    assert_selector "div[role='alert']", text: "The import failed."
  end

  def test_other_variants_have_status_role
    %i[neutral positive warning info].each do |variant|
      render_inline(Whose::MessageComponent.new(variant:)) { "Saved." }

      assert_selector "div[role='status']", text: "Saved."
    end
  end

  def test_message_hides_icon_from_assistive_technology
    render_inline(Whose::MessageComponent.new) { "Saved." }

    assert_selector "div[role='status'] svg[aria-hidden='true']"
  end

  def test_message_shows_the_phosphor_icon_of_each_variant
    { neutral: "info", positive: "check-circle", negative: "warning-octagon", warning: "warning", info: "info" }.each do |variant, icon|
      render_inline(Whose::MessageComponent.new(variant:)) { "Saved." }

      assert_selector "svg[data-icon='#{icon}']"
    end
  end

  def test_info_message_has_info_colours
    render_inline(Whose::MessageComponent.new(variant: :info)) { "Why we ask." }

    assert_selector "div.bg-info-soft.border-info svg.text-info[data-icon='info']"
  end

  def test_message_passes_html_attributes_through
    render_inline(Whose::MessageComponent.new(id: "x", data: { turbo_frame: "y" })) { "Saved." }

    assert_selector "div#x[role='status'][data-turbo-frame='y']"
  end

  def test_message_accepts_string_variant
    render_inline(Whose::MessageComponent.new(variant: "negative")) { "The import failed." }

    assert_selector "div[role='alert']"
  end

  def test_message_rejects_unknown_variant
    error = assert_raises(ArgumentError) { Whose::MessageComponent.new(variant: :loud) }

    assert_equal "Unknown variant: :loud.", error.message
  end
end
