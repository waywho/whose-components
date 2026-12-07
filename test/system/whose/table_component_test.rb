# frozen_string_literal: true

require "application_system_test_case"

class Whose::TableComponentSystemTest < ApplicationSystemTestCase
  def test_the_cells_of_each_row_start_where_their_header_starts
    visit "/rails/view_components/whose/table_component/default"

    header_lefts = lefts("[role=columnheader]")
    assert_equal 4, header_lefts.uniq.size
    %w[action_1 action_2 action_3].each do |id|
      assert_equal header_lefts, lefts("##{id} > [role=cell]")
    end
  end

  def test_the_count_and_the_page_links_show_once_above_the_rows
    visit "/rails/view_components/whose/table_component/pagination?pagination=top"

    assert_selector "#actions_pagination", text: "Displaying actions 1-3 of 45 in total", count: 1
    assert_selector "nav.pagy", count: 1
    assert page.evaluate_script("document.getElementById('actions_pagination').getBoundingClientRect().bottom <= document.querySelector('[role=table]').getBoundingClientRect().top")
  end

  def test_the_pagination_preview_takes_the_place_and_the_count_as_params
    visit "/rails/view_components/whose/table_component/pagination?pagination=both&count=3"

    assert_selector "#actions_pagination", text: "Displaying 3 actions"
    assert_selector "#actions_pagination_bottom", text: "Displaying 3 actions"
    assert_no_selector "nav.pagy"
  end

  def test_the_empty_text_shows_only_while_the_table_has_no_row
    visit "/rails/view_components/whose/table_component/empty"
    assert_selector "#actions [role=cell]", text: "No actions yet."

    page.execute_script("document.getElementById('actions').insertAdjacentHTML('afterbegin', '<div role=\"row\">A row</div>')")
    assert_no_selector "#actions [role=cell]", text: "No actions yet."
  end

  private

  def lefts(selector)
    page.evaluate_script("Array.from(document.querySelectorAll(#{selector.to_json})).map(e => Math.round(e.getBoundingClientRect().left))")
  end
end
