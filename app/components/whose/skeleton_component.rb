# frozen_string_literal: true

class Whose::SkeletonComponent < ViewComponent::Base
  BASE_CLASSES = "flex flex-col gap-3"
  LINE_CLASSES = "h-4 rounded-box bg-border motion-safe:animate-pulse last:w-2/3"

  def initialize(lines: 3, **html_attributes)
    raise ArgumentError, "Lines must be 1 or more: #{lines.inspect}." unless lines.to_i.positive?

    @lines = lines.to_i
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(class: Whose.merge_classes(BASE_CLASSES, @html_attributes[:class]),
                           role: "status", "aria-busy": "true", "aria-label": t(".loading"))
  end
end
