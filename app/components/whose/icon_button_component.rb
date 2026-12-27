# frozen_string_literal: true

class Whose::IconButtonComponent < ViewComponent::Base
  PADDING_CLASSES = { sm: "p-1", md: "p-1.5" }.freeze

  def initialize(icon:, label:, size: :md, tooltip: label, **button_options)
    @icon = Whose::IconComponent.new(icon)
    @button = Whose::ButtonComponent.new(
      **button_options,
      size:,
      tooltip: tooltip.is_a?(Hash) ? { text: label, **tooltip } : tooltip,
      aria: { label:, **button_options[:aria].to_h },
      class: Whose.merge_classes(PADDING_CLASSES[size.to_sym], button_options[:class])
    )
  end

  def call = render(@button) { render(@icon) }
end
