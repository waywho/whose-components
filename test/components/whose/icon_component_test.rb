# frozen_string_literal: true

require "test_helper"

class Whose::IconComponentTest < ViewComponent::TestCase
  def test_icon_renders_the_svg_of_the_named_icon
    render_inline(Whose::IconComponent.new("arrow-counter-clockwise"))

    assert_selector "svg[data-icon='arrow-counter-clockwise'][viewbox='0 0 256 256'] path"
  end

  def test_icon_accepts_a_symbol_name
    render_inline(Whose::IconComponent.new(:check))

    assert_selector "svg[data-icon='check']"
  end

  def test_icon_without_label_is_hidden_from_assistive_technology
    render_inline(Whose::IconComponent.new("check"))

    assert_selector "svg[aria-hidden='true']"
    assert_no_selector "svg[role]"
  end

  def test_icon_with_label_has_img_role_and_label
    render_inline(Whose::IconComponent.new("arrow-counter-clockwise", label: "Undo"))

    assert_selector "svg[role='img'][aria-label='Undo']"
    assert_no_selector "svg[aria-hidden]"
  end

  def test_icon_passes_html_attributes_through
    render_inline(Whose::IconComponent.new("check", id: "x", data: { turbo_frame: "y" }))

    assert_selector "svg#x[data-icon='check'][data-turbo-frame='y']"
  end

  def test_icon_keeps_aria_hidden_with_other_aria_attributes
    render_inline(Whose::IconComponent.new("check", aria: { describedby: "hint" }))

    assert_selector "svg[aria-hidden='true'][aria-describedby='hint']"
  end

  def test_icon_reads_each_file_once
    assert_same Whose::IconComponent.svg("check"), Whose::IconComponent.svg("check")
  end

  def test_icon_rejects_unknown_name
    error = assert_raises(ArgumentError) { Whose::IconComponent.new("nope") }

    assert_equal "Unknown icon: \"nope\".", error.message
  end

  def test_icon_rejects_unknown_size
    error = assert_raises(ArgumentError) { Whose::IconComponent.new("check", size: :xl) }

    assert_equal "Unknown size: :xl.", error.message
  end
end
