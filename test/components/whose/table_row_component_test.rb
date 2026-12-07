# frozen_string_literal: true

require "test_helper"

class Whose::TableRowComponentTest < ViewComponent::TestCase
  def test_each_cell_takes_a_value_or_a_block
    render_inline(Whose::TableRowComponent.new) do |row|
      row.with_cell("Done")
      row.with_cell { "<a href='/edit'>Edit</a>".html_safe }
    end

    assert_selector "[role=row] > [role=cell]", count: 2
    assert_selector "[role=cell]", text: "Done"
    assert_selector "[role=cell] a[href='/edit']", text: "Edit"
  end

  def test_passes_html_attributes_to_the_row_and_to_a_cell
    render_inline(Whose::TableRowComponent.new(id: "action_1", class: "bg-subtle")) do |row|
      row.with_cell("Done", class: "text-right")
    end

    assert_selector "#action_1[role=row].bg-subtle > [role=cell].text-right"
  end
end
