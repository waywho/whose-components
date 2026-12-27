# frozen_string_literal: true

require "test_helper"

class Whose::CollapsibleMessageComponentTest < ViewComponent::TestCase
  def test_collapsible_message_is_closed_with_the_title_in_the_summary
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask")) { "We need it for the form." }

    assert_selector "details:not([open]) > summary strong", text: "Why we ask"
  end

  def test_collapsible_message_puts_the_content_inside_the_details
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask")) { "We need it for the form." }

    assert_selector "details > div", text: "We need it for the form.", visible: :hidden
    assert_no_selector "summary", text: "We need it for the form."
  end

  def test_collapsible_message_shows_the_classes_and_icon_of_each_variant
    {
      neutral: [ "bg-surface.border-border", "text-muted", "info" ],
      positive: [ "bg-positive-soft.border-positive", "text-positive", "check-circle" ],
      negative: [ "bg-negative-soft.border-negative", "text-negative", "warning-octagon" ],
      warning: [ "bg-warning-soft.border-warning", "text-warning", "warning" ],
      info: [ "bg-info-soft.border-info", "text-info", "info" ]
    }.each do |variant, (box_classes, icon_class, icon)|
      render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask", variant:)) { "Body." }

      assert_selector "details.#{box_classes} > summary svg.#{icon_class}[data-icon='#{icon}'][aria-hidden='true']"
    end
  end

  def test_collapsible_message_rejects_unknown_variant
    error = assert_raises(ArgumentError) { Whose::CollapsibleMessageComponent.new(title: "Why we ask", variant: :loud) }

    assert_equal "Unknown variant: :loud.", error.message
  end

  def test_collapsible_message_shows_a_chevron_by_default
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask")) { "Body." }

    assert_selector "summary svg[data-icon='caret-right']"
    assert_no_selector "summary span"
  end

  def test_collapsible_message_shows_the_expand_label_in_place_of_the_chevron
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask", expand_label: "Show details")) { "Body." }

    assert_selector "summary span", text: "Show details"
    assert_no_selector "summary svg[data-icon='caret-right']"
  end

  def test_collapsible_message_shows_the_collapse_label
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask", expand_label: "Show details", collapse_label: "Hide")) { "Body." }

    assert_selector "summary span", text: "Hide"
  end

  def test_collapsible_message_uses_the_expand_label_when_no_collapse_label
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask", expand_label: "Show details")) { "Body." }

    assert_selector "summary span", text: "Show details", count: 2
  end

  def test_collapsible_message_passes_html_attributes_through
    render_inline(Whose::CollapsibleMessageComponent.new(title: "Why we ask", id: "x", class: "mt-4", data: { turbo_frame: "y" })) { "Body." }

    assert_selector "details#x.mt-4.rounded-box[data-turbo-frame='y']"
  end
end
