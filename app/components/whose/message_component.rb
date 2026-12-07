# frozen_string_literal: true

class Whose::MessageComponent < ViewComponent::Base
  BASE_CLASSES = "flex items-start gap-3 rounded-box border p-3 font-sans text-base text-fg"
  VARIANT_CLASSES = {
    neutral: "bg-surface border-border",
    positive: "bg-positive-soft border-positive",
    negative: "bg-negative-soft border-negative",
    warning: "bg-warning-soft border-warning"
  }.freeze
  ICON_CLASSES = {
    neutral: "text-muted",
    positive: "text-positive",
    negative: "text-negative",
    warning: "text-warning"
  }.freeze
  ICONS = {
    neutral: '<circle cx="12" cy="12" r="9"/><path d="M12 16v-5"/><path d="M12 8h.01"/>',
    positive: '<circle cx="12" cy="12" r="9"/><path d="m8.5 12.5 2.5 2.5 4.5-5"/>',
    negative: '<path d="M8.3 3h7.4L21 8.3v7.4L15.7 21H8.3L3 15.7V8.3z"/><path d="M12 8v5"/><path d="M12 16h.01"/>',
    warning: '<path d="M12 3.5 2.5 20h19z"/><path d="M12 10v4"/><path d="M12 17h.01"/>'
  }.freeze

  def initialize(variant: :neutral, **html_attributes)
    @variant = variant.to_sym
    raise ArgumentError, "Unknown variant: #{variant.inspect}." unless VARIANT_CLASSES.key?(@variant)

    @html_attributes = html_attributes
  end

  def render?
    content.present?
  end

  def attributes
    { role: @variant == :negative ? "alert" : "status" }.merge(
      @html_attributes,
      class: Whose.merge_classes(BASE_CLASSES, VARIANT_CLASSES[@variant], @html_attributes[:class])
    )
  end

  def icon_classes
    "size-5 shrink-0 mt-0.5 #{ICON_CLASSES[@variant]}"
  end

  def icon
    ICONS[@variant].html_safe
  end
end
