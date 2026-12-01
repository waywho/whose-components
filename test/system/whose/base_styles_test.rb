# frozen_string_literal: true

require "application_system_test_case"

class Whose::BaseStylesSystemTest < ApplicationSystemTestCase
  setup do
    visit "/rails/view_components/whose/button_component/primary"
    execute_script(<<~JS)
      document.body.insertAdjacentHTML("beforeend", `
        <button id="plain">Plain</button>
        <button id="off" disabled>Off</button>
        <details><summary id="summary">More</summary></details>
        <input id="check" type="checkbox">
        <h1 id="heading">Heading</h1>
        <div id="accent" class="bg-accent">Accent</div>
      `)
    JS
  end

  def test_clickable_elements_show_a_pointer_and_disabled_ones_do_not
    assert_equal "pointer", style("#plain", "cursor")
    assert_equal "pointer", style("#summary", "cursor")
    assert_equal "not-allowed", style("#off", "cursor")
  end

  def test_native_controls_follow_the_theme
    assert_equal "light dark", style("html", "color-scheme")
    assert_equal style("#accent", "background-color"), style("#check", "accent-color")
  end

  def test_selection_uses_the_accent_and_headings_balance
    assert_equal style("#accent", "background-color"),
      evaluate_script("getComputedStyle(document.body, '::selection').backgroundColor")
    assert_equal "balance", style("#heading", "text-wrap-style")
  end

  def test_reduced_motion_turns_off_transitions
    page.driver.browser.page.command("Emulation.setEmulatedMedia",
      features: [ { name: "prefers-reduced-motion", value: "reduce" } ])

    assert_equal "none", style("#plain", "transition-property")
  end

  private

  def style(selector, property)
    evaluate_script("getComputedStyle(document.querySelector('#{selector}')).getPropertyValue('#{property}')")
  end
end
