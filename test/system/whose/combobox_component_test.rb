# frozen_string_literal: true

require "application_system_test_case"

class Whose::ComboboxComponentSystemTest < ApplicationSystemTestCase
  setup { visit "/rails/view_components/whose/combobox_component/default" }

  def test_a_click_opens_the_full_list_and_a_second_click_closes_it
    field.click
    assert_options "Claude", "Claude Code", "ChatGPT", "Gemini"

    field.click
    assert_list_closed
  end

  def test_typing_shows_the_options_that_match
    field.send_keys "cla"

    assert_options "Claude", "Claude Code"
  end

  def test_another_word_of_an_option_finds_it_and_a_click_picks_it
    field.send_keys "openai"
    assert_options "ChatGPT"
    find("[role=option]", text: "ChatGPT").click

    assert_field "AI tool", with: "ChatGPT"
    assert_list_closed
  end

  def test_a_full_name_closes_the_list
    field.send_keys "claud"
    assert_options "Claude", "Claude Code"

    field.send_keys "e"
    assert_list_closed
  end

  def test_text_with_no_match_closes_the_list_and_stays
    field.send_keys "Lov"

    assert_list_closed
    assert_field "AI tool", with: "Lov"
  end

  def test_the_arrow_keys_mark_an_option_and_enter_picks_it
    field.send_keys :down, :down
    assert_marked "Claude Code"

    field.send_keys :up, :up
    assert_marked "Gemini"

    field.send_keys :down
    assert_marked "Claude"

    field.send_keys :enter
    assert_field "AI tool", with: "Claude"
    assert_list_closed
  end

  def test_escape_closes_the_list_and_keeps_the_text
    field.send_keys "cla"
    assert_options "Claude", "Claude Code"

    field.send_keys :escape
    assert_list_closed
    assert_field "AI tool", with: "cla"
  end

  def test_leaving_the_field_closes_the_list
    field.click
    assert_selector "[role=option]", text: "Gemini"

    field.send_keys :tab
    assert_list_closed
  end

  def test_the_list_opens_with_all_options_after_a_pick
    field.send_keys "Gemini"
    assert_list_closed

    field.click
    assert_options "Claude", "Claude Code", "ChatGPT", "Gemini"
  end

  private

  def field
    find_field("AI tool")
  end

  def assert_options(*names)
    assert_selector "[role=combobox][aria-expanded=true]"
    assert_selector "[role=option]", count: names.size
    names.each { assert_selector "[role=option]", exact_text: it }
  end

  def assert_marked(name)
    assert_selector "[role=option][aria-selected=true]", count: 1, exact_text: name
    assert_selector "[role=combobox][aria-activedescendant='#{find("[role=option][aria-selected=true]")[:id]}']"
  end

  def assert_list_closed
    assert_selector "[role=combobox][aria-expanded=false]"
    assert_no_selector "[role=option]"
  end
end
