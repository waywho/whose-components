# frozen_string_literal: true

class Whose::DropdownComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  def default
    dropdown_component(label: "Site") do |dropdown|
      dropdown.with_item(label: "Site", href: "/rails/view_components/whose/dropdown_component/default", active: true)
      dropdown.with_item(label: "Hub", href: "#hub")
      dropdown.with_item(label: "Account", href: "#account")
    end
  end
end
