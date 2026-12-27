# frozen_string_literal: true

class Whose::ButtonComponent < ViewComponent::Base
  BASE_CLASSES = "inline-flex items-center justify-center gap-2 rounded-box font-sans font-semibold " \
                 "cursor-pointer focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-accent " \
                 "disabled:pointer-events-none disabled:opacity-50 aria-disabled:pointer-events-none aria-disabled:opacity-50"
  VARIANT_CLASSES = {
    primary: "bg-accent text-on-accent border border-transparent hover:opacity-90",
    secondary: "bg-secondary text-fg border border-secondary-border " \
               "hover:bg-secondary-hover hover:text-secondary-hover-text hover:border-secondary-hover-border",
    danger: "bg-negative text-surface border border-transparent hover:opacity-90",
    invisible: "bg-transparent text-fg border border-transparent hover:bg-accent-soft hover:text-accent-text"
  }.freeze
  SIZE_CLASSES = {
    sm: "px-3 py-1 text-sm",
    md: "px-3 py-1.5 text-sm"
  }.freeze

  def initialize(variant: :primary, size: :md, href: nil, type: "button", disabled: false, full: false, submits_with: nil, tooltip: nil, **html_attributes)
    @variant = variant.to_sym
    @size = size.to_sym
    raise ArgumentError, "Unknown variant: #{variant.inspect}." unless VARIANT_CLASSES.key?(@variant)
    raise ArgumentError, "Unknown size: #{size.inspect}." unless SIZE_CLASSES.key?(@size)

    @href = href
    @type = type
    @disabled = disabled
    @full = full
    @html_attributes = submits_with ? html_attributes.deep_merge(data: { turbo_submits_with: submits_with }) : html_attributes
    @tooltip = build_tooltip(**(tooltip.is_a?(Hash) ? tooltip : { text: tooltip })) if tooltip
  end

  def attributes
    described_by_tooltip.deep_merge(@html_attributes).merge(
      class: Whose.merge_classes(BASE_CLASSES, VARIANT_CLASSES[@variant], SIZE_CLASSES[@size], width_class, @html_attributes[:class])
    )
  end

  private

  def build_tooltip(**options)
    Whose::TooltipComponent.new(**options, class: Whose.merge_classes(width_class, options[:class]))
  end

  def with_tooltip(&) = @tooltip ? render(@tooltip, &) : capture(&)

  def described_by_tooltip
    return {} if @tooltip.nil? || @tooltip.text == @html_attributes.dig(:aria, :label) || @html_attributes.key?(:"aria-describedby")

    { aria: { describedby: @tooltip.id } }
  end

  def width_class
    @full ? "w-full" : "w-fit"
  end
end
