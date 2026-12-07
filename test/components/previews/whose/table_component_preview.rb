# frozen_string_literal: true

class Whose::TableComponentPreview < ViewComponent::Preview
  include Pagy::Method

  def default
  end

  # @param pagination select { choices: [both, top, bottom] }
  # @param count [Integer] number
  def pagination(pagination: :both, count: 45)
    pagy = pagy(:offset, Array.new(count.to_i), page: 1, limit: 3,
                request: { base_url: "http://localhost", path: "/", params: {} }).first
    render_with_template(locals: { pagy:, pagination: })
  end

  def empty
  end
end
