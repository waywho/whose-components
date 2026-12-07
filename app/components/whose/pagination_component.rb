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
    item_name = @item_name && h(@item_name.pluralize(@pagy.count))
    (pagy_43? ? @pagy.info_tag(item_name:) : helpers.pagy_info(@pagy, item_name:)).html_safe
  end

  def nav
    (pagy_43? ? @pagy.series_nav : helpers.pagy_nav(@pagy)).html_safe
  end

  def pages?
    @pagy.last > 1
  end

  private

  # Pagy 43 has the helpers on the pagy object. Pagy 9 has them in Pagy::Frontend, which the app includes in its helpers.
  def pagy_43?
    @pagy.respond_to?(:series_nav)
  end
end
