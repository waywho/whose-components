# frozen_string_literal: true

class Whose::TableComponentPreview < ViewComponent::Preview
  include Pagy::Method

  def default
  end

  def pagination_one_page
    render_pagination(count: 3)
  end

  def pagination_above
    render_pagination(count: 45)
  end

  def pagination_below
    render_pagination(count: 45, pagination: :bottom)
  end

  def pagination_above_and_below
    render_pagination(count: 45, pagination: :both)
  end

  def empty
  end

  private

  def render_pagination(count:, pagination: :top)
    pagy = pagy(:offset, Array.new(count), page: 1, limit: 3,
                request: { base_url: "http://localhost", path: "/", params: {} }).first
    render_with_template(template: "whose/table_component_preview/pagination", locals: { pagy:, pagination: })
  end
end
