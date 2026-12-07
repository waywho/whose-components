# frozen_string_literal: true

class Whose::CardComponent < ViewComponent::Base
  renders_one :header
  renders_one :footer

  BASE_CLASSES = "rounded-box bg-surface font-sans text-fg shadow-sm dark:border dark:border-border"

  def initialize(padded: true, **html_attributes)
    @padded = padded
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(
      class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]),
      data: { card: true }.merge(@html_attributes[:data] || {})
    )
  end

  def body_classes
    "p-4" if @padded
  end
end
