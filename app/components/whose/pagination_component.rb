# frozen_string_literal: true

class Whose::PaginationComponent < ViewComponent::Base
  BASE_CLASSES = "flex flex-wrap items-center justify-between gap-3 font-sans text-sm text-muted"

  def initialize(pagy:, item_name: nil, **html_attributes)
    @pagy = pagy
    @item_name = item_name
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]))
  end

  def info
    @pagy.info_tag(item_name: @item_name && h(@item_name.pluralize(@pagy.count))).html_safe
  end

  def pages?
    @pagy.last > 1
  end
end
