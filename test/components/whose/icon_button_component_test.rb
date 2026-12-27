# frozen_string_literal: true

require "test_helper"

class Whose::IconButtonComponentTest < ViewComponent::TestCase
  def test_label_is_the_name_and_the_tooltip_of_the_button
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete"))

    assert_selector "button[type=button][aria-label=Delete]:not([aria-describedby]) svg[data-icon=trash][aria-hidden=true]"
    assert_selector "button + [role=tooltip]", text: "Delete"
  end

  def test_given_tooltip_replaces_the_label_as_the_tooltip
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete", tooltip: "Delete the row"))

    tooltip = page.find("[role=tooltip]", text: "Delete the row")

    assert_selector "button[aria-label=Delete][aria-describedby='#{tooltip[:id]}']"
  end

  def test_tooltip_options_without_a_text_keep_the_label
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete", tooltip: { id: "hint", placement: :left }))

    assert_selector "span#hint [role=tooltip]", text: "Delete"
  end

  def test_padding_is_the_same_on_all_sides
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete"))

    assert_selector "button.p-1\\.5"
    assert_no_selector "button.px-3"
  end

  def test_small_button_has_less_padding
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete", size: "sm"))

    assert_selector "button.p-1"
  end

  def test_button_options_go_to_the_button
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete", variant: :danger, type: "submit", disabled: true))

    assert_selector "button.bg-negative[type=submit][disabled]"
  end

  def test_renders_link_when_href_given
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Edit", href: "/x"))

    assert_selector "a[href='/x'][aria-label=Edit] svg"
  end

  def test_keeps_given_class_and_aria
    render_inline(Whose::IconButtonComponent.new(icon: "trash", label: "Delete", class: "mt-4", aria: { describedby: "note" }))

    assert_selector "button.mt-4.p-1\\.5[aria-label=Delete][aria-describedby=note]"
  end

  def test_rejects_unknown_size
    assert_raises(ArgumentError) { Whose::IconButtonComponent.new(icon: "trash", label: "Delete", size: :xl) }
  end

  def test_rejects_unknown_icon
    assert_raises(ArgumentError) { Whose::IconButtonComponent.new(icon: "no-such-icon", label: "Delete") }
  end
end
