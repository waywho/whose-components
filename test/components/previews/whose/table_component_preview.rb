# frozen_string_literal: true

class Whose::TableComponentPreview < ViewComponent::Preview
  include Pagy::Method

  def default
  end

  def one_page
    render_with_template(template: "whose/table_component_preview/pagination", locals: { pagy: build_pagy(count: 3) })
  end

  def many_pages
    render_with_template(template: "whose/table_component_preview/pagination", locals: { pagy: build_pagy(count: 45) })
  end

  def empty
  end

  private

  def build_pagy(count:)
    pagy(:offset, Array.new(count), page: 1, limit: 3,
         request: { base_url: "http://localhost", path: "/", params: {} }).first
  end
end
