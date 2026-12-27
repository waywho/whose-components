# frozen_string_literal: true

class Whose::CollapsibleMessageComponent < ViewComponent::Base
  def initialize(title:, variant: :neutral, expand_label: nil, collapse_label: nil, **html_attributes)
    @title = title
    @variant = variant.to_sym
    raise ArgumentError, "Unknown variant: #{variant.inspect}." unless Whose::MessageComponent::VARIANT_CLASSES.key?(@variant)

    @expand_label = expand_label
    @collapse_label = collapse_label || expand_label
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(
      class: Whose.merge_classes(Whose::MessageComponent::BASE_CLASSES, "group block gap-0 p-0",
                                 Whose::MessageComponent::VARIANT_CLASSES[@variant], @html_attributes[:class])
    )
  end

  def icon_class = Whose::MessageComponent::ICON_CLASSES[@variant]

  def icon
    Whose::IconComponent.new(Whose::MessageComponent::ICONS[@variant], class: "mt-0.5 #{icon_class}")
  end

  def chevron
    Whose::IconComponent.new("caret-right", class: "mt-0.5 transition-transform group-open:rotate-90 motion-reduce:transition-none #{icon_class}")
  end
end
