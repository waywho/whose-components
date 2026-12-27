# frozen_string_literal: true

# The gap uses margin, so a pointer that moves onto the tooltip hides it.
# The position is fixed, because the frame of a table or a list cuts off a tooltip with an absolute position.
# The scope keeps each tooltip at its own element when JavaScript copies the markup, for example two rows from one template.
class Whose::TooltipComponent < ViewComponent::Base
  PLACEMENTS = {
    top: "bottom-[anchor(top)] left-[anchor(center)] -translate-x-1/2 mb-2",
    bottom: "top-[anchor(bottom)] left-[anchor(center)] -translate-x-1/2 mt-2",
    left: "right-[anchor(left)] top-[anchor(center)] -translate-y-1/2 mr-2",
    right: "left-[anchor(right)] top-[anchor(center)] -translate-y-1/2 ml-2"
  }.freeze

  attr_reader :text, :id, :placement_classes

  BASE_CLASSES = "group/tooltip relative inline-flex w-fit"

  def initialize(text:, placement: :top, **html_attributes)
    @text = text
    @html_attributes = html_attributes
    @placement_classes = PLACEMENTS.fetch(placement.to_sym) { raise ArgumentError, "Unknown placement: #{placement.inspect}" }
    @id = "whose-tooltip-#{SecureRandom.hex(4)}"
  end

  def attributes
    @html_attributes.merge(
      class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]),
      style: [ "anchor-name: --#{id}; anchor-scope: --#{id}", @html_attributes[:style] ].compact.join("; ")
    )
  end
end
