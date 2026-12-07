# frozen_string_literal: true

class Whose::MessageComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  def variants
    render_with_template
  end

  def long_text
    message_component(variant: :warning) do
      "The app keeps its data in the browser. If you clear the browser data, the app loses your drafts. " \
        "Export your drafts before you change to a different browser or a different computer."
    end
  end
end
