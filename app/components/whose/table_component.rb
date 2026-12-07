# frozen_string_literal: true

class Whose::TableComponent < ViewComponent::Base
  BASE_CLASSES = "flex flex-col gap-3 font-sans"
  FRAME_CLASSES = "overflow-x-auto rounded-box border border-border bg-surface"
  SUBGRID_CLASSES = "col-span-full grid grid-cols-subgrid"
  HEADER_CLASSES = "px-4 py-3 text-left font-medium text-muted"
  EMPTY_CLASSES = "hidden only:block col-span-full px-4 py-6 text-center text-muted"

  renders_many :headers, ->(title = nil, width: "auto", **html_attributes) do
    @tracks << width
    tag.div(title, **html_attributes, role: "columnheader", class: Whose.merge_classes(HEADER_CLASSES, html_attributes[:class]))
  end

  def initialize(id: nil, pagy: nil, item_name: nil, empty: nil, **html_attributes)
    @id = id
    @pagy = pagy
    @item_name = item_name
    @empty = empty
    @html_attributes = html_attributes
    @tracks = []
  end

  def attributes
    @html_attributes.merge(class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]))
  end

  def before_render
    raise ArgumentError, "Add one header for each column." unless headers?
  end

  def grid_template_columns
    "grid-template-columns: #{@tracks.join(' ')}"
  end

  def pagination_id
    "#{@id}_pagination" if @id
  end
end
