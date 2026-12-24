# frozen_string_literal: true

class Whose::MessageComponent < ViewComponent::Base
  BASE_CLASSES = "flex items-start gap-3 rounded-box border p-3 font-sans text-base text-fg"
  VARIANT_CLASSES = {
    neutral: "bg-surface border-border",
    positive: "bg-positive-soft border-positive",
    negative: "bg-negative-soft border-negative",
    warning: "bg-warning-soft border-warning",
    info: "bg-info-soft border-info"
  }.freeze
  ICON_CLASSES = {
    neutral: "text-muted",
    positive: "text-positive",
    negative: "text-negative",
    warning: "text-warning",
    info: "text-info"
  }.freeze
  ICONS = {
    neutral: "info",
    positive: "check-circle",
    negative: "warning-octagon",
    warning: "warning",
    info: "info"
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

  def icon
    Whose::IconComponent.new(ICONS[@variant], class: "mt-0.5 #{ICON_CLASSES[@variant]}")
  end
end
