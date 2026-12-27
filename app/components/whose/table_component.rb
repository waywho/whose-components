# frozen_string_literal: true

class Whose::TableComponent < ViewComponent::Base
  BASE_CLASSES = "flex flex-col gap-3 font-sans"
  FRAME_CLASSES = "overflow-x-auto rounded-box border border-box-border bg-surface shadow-box"
  SUBGRID_CLASSES = "col-span-full grid grid-cols-subgrid"
  HEADER_CLASSES = "break-keep wrap-break-word px-4 py-3 text-left text-sm font-semibold text-muted"
  EMPTY_CLASSES = "hidden only:block col-span-full px-4 py-6 text-center text-muted"

  renders_many :headers, ->(title = nil, width: "auto", **html_attributes) do
    @tracks << width
    tag.div(title, **html_attributes, role: "columnheader", class: Whose.merge_classes(HEADER_CLASSES, html_attributes[:class]))
  end

  PAGINATIONS = { top: %i[top], bottom: %i[bottom], both: %i[top bottom] }.freeze
  PAGINATION_ID_SUFFIXES = { top: "_pagination", bottom: "_pagination_bottom" }.freeze

  def initialize(id: nil, pagy: nil, item_name: nil, pagination: :both, empty: nil, **html_attributes)
    @paginations = PAGINATIONS.fetch(pagination.to_sym) do
      raise ArgumentError, "Unknown pagination: #{pagination.inspect}. Use :top, :bottom or :both."
    end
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

  def pagination(place)
    return unless @pagy && @paginations.include?(place)

    tag.div(render(Whose::PaginationComponent.new(pagy: @pagy, item_name: @item_name)),
            id: ("#{@id}#{PAGINATION_ID_SUFFIXES.fetch(place)}" if @id))
  end
end
