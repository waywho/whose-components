# frozen_string_literal: true

require "application_system_test_case"

class Whose::DropdownComponentSystemTest < ApplicationSystemTestCase
  def test_button_opens_the_list_and_escape_closes_it
    visit "/rails/view_components/whose/dropdown_component/default"

    assert_no_link "Hub"
    click_on "Site"
    assert_link "Hub"

    find("body").send_keys(:escape)
    assert_no_link "Hub"
  end
end
