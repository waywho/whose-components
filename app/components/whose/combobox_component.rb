# frozen_string_literal: true

class Whose::ComboboxComponent < ViewComponent::Base
  ACTIONS = "click->whose-combobox#toggle input->whose-combobox#filter keydown->whose-combobox#navigate blur->whose-combobox#close"
  INPUT_CLASSES = "#{Whose::Form::FieldComponent::CLASSES[:input]} pr-10".freeze

  attr_reader :label, :options, :id

  def initialize(label:, options:, **html_attributes)
    @label = label
    @options = options.map { |option, words| [ option, [ option, *words ].join("\n").downcase ] }
    @html_attributes = html_attributes
    @id = html_attributes[:id] || "whose-combobox-#{SecureRandom.hex(4)}"
  end

  def list_id
    "#{id}-list"
  end

  def input_attributes
    data = @html_attributes[:data] || {}
    @html_attributes.merge(
      id:, type: "text", autocomplete: "off", role: "combobox",
      class: Whose.merge_classes(INPUT_CLASSES, @html_attributes[:class]),
      aria: { autocomplete: "list", expanded: "false", controls: list_id }.merge(@html_attributes[:aria] || {}),
      data: data.merge(whose_combobox_target: "input", action: [ ACTIONS, data[:action] ].compact.join(" "))
    )
  end
end
