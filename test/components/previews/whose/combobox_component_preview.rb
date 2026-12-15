# frozen_string_literal: true

class Whose::ComboboxComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  OPTIONS = [ "Claude", "Claude Code", [ "ChatGPT", %w[gpt openai] ], "Gemini" ].freeze

  def default
    combobox_component(label: "AI tool", options: OPTIONS, placeholder: "Pick from the list, or type a name")
  end

  def with_a_value
    combobox_component(label: "AI tool", options: OPTIONS, value: "Gemini")
  end
end
