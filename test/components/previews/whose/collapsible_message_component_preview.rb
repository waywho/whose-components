# frozen_string_literal: true

class Whose::CollapsibleMessageComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  def variants
    render_with_template
  end

  def text_toggle
    collapsible_message_component(title: "Why we ask for your address", variant: :info, expand_label: "Show details", collapse_label: "Hide") do
      "The form needs the address of the land. You find it on the land title deed."
    end
  end
end
