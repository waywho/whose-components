# frozen_string_literal: true

class Whose::TableRowComponent < ViewComponent::Base
  BASE_CLASSES = "#{Whose::TableComponent::SUBGRID_CLASSES} items-start".freeze
  CELL_CLASSES = "wrap-break-word px-4 py-3"

  renders_many :cells, ->(value = nil, **html_attributes, &block) do
    attributes = html_attributes.merge(role: "cell", class: Whose.merge_classes(CELL_CLASSES, html_attributes[:class]))
    block ? tag.div(**attributes, &block) : tag.div(value, **attributes)
  end

  def initialize(**html_attributes)
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(role: "row", class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]))
  end
end
