# frozen_string_literal: true

require "test_helper"

class Whose::TableComponentTest < ViewComponent::TestCase
  include Pagy::Method

  def test_each_header_adds_one_column_with_its_width
    render_inline(Whose::TableComponent.new) do |table|
      table.with_header("Status")
      table.with_header("Action", width: "minmax(0, 2fr)")
    end

    assert_selector "[role=table][style='grid-template-columns: auto minmax(0, 2fr)']"
    assert_selector "[role=table] > [role=rowgroup] > [role=row] > [role=columnheader]", count: 2
    assert_selector "[role=columnheader]", text: "Action"
  end

  def test_a_header_breaks_inside_a_chinese_word_only_when_it_does_not_fit
    render_inline(Whose::TableComponent.new) { it.with_header("版本") }

    assert_selector "[role=columnheader].break-keep.wrap-break-word", text: "版本"
  end

  def test_the_rows_go_into_a_row_group_with_the_id_of_the_table
    render_inline(Whose::TableComponent.new(id: "actions")) do |table|
      table.with_header("Status")
      "<div id='row_1'>Done</div>".html_safe
    end

    assert_selector "[role=table] > #actions[role=rowgroup] > #row_1", text: "Done"
  end

  def test_shows_one_pagination_with_the_count_above_the_rows
    render_inline(Whose::TableComponent.new(id: "actions", pagy: build_pagy(count: 25), item_name: "action", pagination: :top)) do |table|
      table.with_header("Status")
    end

    assert_selector "#actions_pagination", text: "Displaying actions 1-10 of 25 in total", count: 1
    assert_selector "#actions_pagination + * [role=table]"
    assert_selector "nav.pagy", count: 1
  end

  def test_shows_the_pagination_below_the_rows
    render_inline(Whose::TableComponent.new(id: "actions", pagy: build_pagy(count: 25), pagination: :bottom)) { it.with_header("Status") }

    assert_no_selector "#actions_pagination"
    assert_selector "* + #actions_pagination_bottom nav.pagy", count: 1
    assert_selector ".pagy.info", count: 1
  end

  def test_shows_the_pagination_above_and_below_the_rows
    render_inline(Whose::TableComponent.new(id: "actions", pagy: build_pagy(count: 25), pagination: :both)) { it.with_header("Status") }

    assert_selector "#actions_pagination nav.pagy"
    assert_selector "#actions_pagination_bottom nav.pagy"
    assert_selector ".pagy.info", count: 2
  end

  def test_shows_the_pagination_above_and_below_the_rows_when_no_place_is_given
    render_inline(Whose::TableComponent.new(id: "actions", pagy: build_pagy(count: 25))) { it.with_header("Status") }

    assert_selector "#actions_pagination nav.pagy"
    assert_selector "#actions_pagination_bottom nav.pagy"
  end

  def test_an_unknown_pagination_place_raises
    error = assert_raises(ArgumentError) { Whose::TableComponent.new(pagination: :left) }

    assert_equal "Unknown pagination: :left. Use :top, :bottom or :both.", error.message
  end

  def test_shows_no_pagination_without_pagy
    render_inline(Whose::TableComponent.new(id: "actions")) { it.with_header("Status") }

    assert_no_selector "#actions_pagination"
    assert_no_selector ".pagy"
  end

  def test_the_empty_text_is_a_row_in_the_row_group
    render_inline(Whose::TableComponent.new(id: "actions", empty: "No actions yet.")) { it.with_header("Status") }

    assert_selector "#actions > [role=row] [role=cell]", text: "No actions yet.", visible: :all
  end

  def test_renders_no_empty_row_without_an_empty_text
    render_inline(Whose::TableComponent.new(id: "actions")) { it.with_header("Status") }

    assert_no_selector "#actions > [role=row]", visible: :all
  end

  def test_passes_html_attributes_to_the_wrapper
    render_inline(Whose::TableComponent.new(data: { turbo_frame: "y" }, class: "mt-4")) { it.with_header("Status") }

    assert_selector "div.mt-4[data-turbo-frame='y'] [role=table]"
  end

  def test_a_table_with_no_header_raises
    error = assert_raises(ArgumentError) { render_inline(Whose::TableComponent.new) }

    assert_equal "Add one header for each column.", error.message
  end

  private

  def build_pagy(count:)
    pagy(:offset, Array.new(count), page: 1, limit: 10,
         request: { base_url: "http://example.test", path: "/items", params: {} }).first
  end
end
