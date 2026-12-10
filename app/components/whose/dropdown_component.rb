# frozen_string_literal: true

class Whose::DropdownComponent < ViewComponent::Base
  BASE_CLASSES = "inline-flex font-sans"
  LINK_CLASSES = "flex rounded-box px-3 py-2 text-sm font-semibold focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-accent"

  renders_many :items, ->(label:, href:, active: false) do
    link_to label, href, class: [ LINK_CLASSES, active ? "bg-accent-soft text-accent-text" : "text-muted hover:text-fg" ], aria: { current: ("page" if active) }
  end

  attr_reader :label, :id

  def initialize(label:, **html_attributes)
    @label = label
    @html_attributes = html_attributes
    @id = "whose-dropdown-#{SecureRandom.hex(4)}"
  end

  def attributes
    @html_attributes.merge(class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]))
  end
end
