# frozen_string_literal: true

require "test_helper"

class Whose::DropdownComponentTest < ViewComponent::TestCase
  def test_button_opens_the_popover_with_the_links
    render_dropdown

    popover_id = page.find("[popover=auto]", visible: :all)[:id]
    assert_selector "button[type=button][popovertarget='#{popover_id}']", text: "Site"
    assert_selector "##{popover_id} a[href='/hub']", text: "Hub", visible: :all
  end

  def test_active_item_is_the_current_page
    render_dropdown

    assert_selector "a[href='/site'][aria-current=page]", visible: :all
    assert_no_selector "a[href='/hub'][aria-current]", visible: :all
  end

  def test_each_dropdown_has_its_own_popover
    render_inline(Whose::DropdownComponent.new(label: "One"))
    first_id = page.find("[popover]", visible: :all)[:id]
    render_inline(Whose::DropdownComponent.new(label: "Two"))

    assert_not_equal first_id, page.find("[popover]", visible: :all)[:id]
  end

  private

  def render_dropdown
    render_inline(Whose::DropdownComponent.new(label: "Site")) do |dropdown|
      dropdown.with_item(label: "Site", href: "/site", active: true)
      dropdown.with_item(label: "Hub", href: "/hub")
    end
  end
end
