# frozen_string_literal: true

require "test_helper"

class Whose::PaginationComponentTest < ViewComponent::TestCase
  include Pagy::Method

  def test_shows_the_count_and_no_page_links_for_one_page
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 5), item_name: "action"))

    assert_text "Displaying 5 actions"
    assert_no_selector "nav"
  end

  def test_shows_the_range_and_the_total_next_to_the_page_links
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 95, page: 3), item_name: "action"))

    assert_text "Displaying actions 21-30 of 95 in total"
    assert_selector "nav.pagy.series-nav"
  end

  def test_uses_the_singular_item_name_for_one_item_and_items_with_no_name
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 1), item_name: "action"))
    assert_text "Displaying 1 action"

    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 5)))
    assert_text "Displaying 5 items"
  end

  def test_says_that_no_items_exist
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 0), item_name: "action"))

    assert_text "No actions found"
  end

  def test_escapes_the_item_name
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 5), item_name: "<b>action</b>"))

    assert_no_selector "b"
  end

  def test_marks_current_page
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 95, page: 3)))

    assert_selector "nav.pagy.series-nav a[aria-current=page]", text: "3"
  end

  def test_passes_html_attributes_through
    render_inline(Whose::PaginationComponent.new(pagy: build_pagy(count: 95), id: "x", data: { turbo_frame: "y" }, class: "extra"))

    assert_selector "div#x.extra[data-turbo-frame='y'] nav.pagy"
  end

  private

  def build_pagy(count:, page: 1)
    pagy(:offset, Array.new(count), page:, limit: 10,
         request: { base_url: "http://example.test", path: "/items", params: {} }).first
  end
end
