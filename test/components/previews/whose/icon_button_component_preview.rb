# frozen_string_literal: true

class Whose::IconButtonComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  def primary
    icon_button_component(icon: "check", label: "Confirm")
  end

  def secondary
    icon_button_component(icon: "pencil-simple", label: "Edit", variant: :secondary)
  end

  def danger
    icon_button_component(icon: "trash", label: "Delete", variant: :danger)
  end

  def invisible
    icon_button_component(icon: "x", label: "Close", variant: :invisible)
  end

  def small
    icon_button_component(icon: "trash", label: "Delete", variant: :danger, size: :sm)
  end

  def link
    icon_button_component(icon: "pencil-simple", label: "Edit", href: "/lookbook")
  end

  def disabled
    icon_button_component(icon: "trash", label: "Delete", disabled: true)
  end

  def next_to_buttons
  end
end
