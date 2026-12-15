# frozen_string_literal: true

require "test_helper"

class Whose::ComboboxComponentTest < ViewComponent::TestCase
  def test_the_label_belongs_to_the_field_and_the_field_controls_the_list
    render_combobox

    field = page.find_field("AI tool", placeholder: "Type a name")
    assert_equal "combobox", field[:role]
    assert_equal "false", field["aria-expanded"]
    assert_selector "##{field["aria-controls"]}[role=listbox]", visible: :all
  end

  def test_each_option_is_in_the_closed_list
    render_combobox

    assert_selector "[role=listbox][hidden] [role=option]", count: 2, visible: :all
    assert_selector "[role=option]", exact_text: "Claude", visible: :all
    assert_selector "[role=option]", exact_text: "ChatGPT", visible: :all
  end

  def test_the_field_takes_a_name_a_value_and_html_attributes
    render_combobox(name: "tool", value: "Claude", required: true, data: { guide_target: "tool" })

    assert_selector "input[name=tool][required][data-guide-target=tool]"
    assert_field "AI tool", with: "Claude"
  end

  def test_data_of_the_app_keeps_the_controller_of_the_component
    render_combobox(data: { action: "input->guide#show" })

    assert_includes page.find_field("AI tool")["data-action"].split, "input->guide#show"
    assert_includes page.find_field("AI tool")["data-action"].split, "input->whose-combobox#filter"
  end

  def test_two_comboboxes_have_their_own_ids
    render_combobox
    first_id = page.find_field("AI tool")[:id]
    render_combobox

    assert_not_equal first_id, page.find_field("AI tool")[:id]
  end

  private

  def render_combobox(**)
    render_inline(Whose::ComboboxComponent.new(label: "AI tool", placeholder: "Type a name",
                                               options: [ "Claude", [ "ChatGPT", %w[gpt openai] ] ], **))
  end
end
