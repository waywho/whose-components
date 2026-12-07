# frozen_string_literal: true

class Whose::ListComponent < ViewComponent::Base
  renders_many :rows, Whose::ListRowComponent

  BASE_CLASSES = "w-full divide-y divide-border overflow-hidden rounded-box border border-box-border bg-surface font-sans shadow-box"

  def initialize(**html_attributes)
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]))
  end
end
