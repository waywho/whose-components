# frozen_string_literal: true

class Whose::SkeletonComponent < ViewComponent::Base
  DELAY_CLASSES = "transition-[visibility] delay-300 starting:invisible"
  BASE_CLASSES = "flex flex-col gap-3 #{DELAY_CLASSES}".freeze
  PULSE_CLASSES = "motion-safe:animate-pulse"
  LINE_CLASSES = "h-4 rounded-box bg-skeleton last:w-2/3"
  FIELD_CLASSES = "flex flex-col gap-1"
  FIELD_LABEL_CLASSES = "w-1/3 rounded-box bg-skeleton text-sm"
  FIELD_INPUT_CLASSES = "rounded-box border border-transparent bg-skeleton px-3 py-1.5 text-sm font-sans"
  CARD_CLASSES = "rounded-box border border-box-border bg-surface font-sans shadow-box #{PULSE_CLASSES} #{DELAY_CLASSES}".freeze
  CARD_HEADER_CLASSES = "border-b border-border px-4 py-3"
  CARD_HEADING_CLASSES = "w-24 rounded-box bg-skeleton text-xl font-semibold"
  CARD_BODY_CLASSES = "flex flex-col gap-3 p-4"

  def initialize(lines: nil, fields: nil, card: false, **html_attributes)
    raise ArgumentError, "Lines must be 1 or more: #{lines.inspect}." if lines && !lines.to_i.positive?
    raise ArgumentError, "Fields must be 1 or more: #{fields.inspect}." if fields && !fields.to_i.positive?

    @lines = lines&.to_i || (fields ? 0 : 3)
    @fields = fields.to_i
    @card = card
    @html_attributes = html_attributes
  end

  def attributes
    @html_attributes.merge(class: Whose.merge_classes(@card ? CARD_CLASSES : BASE_CLASSES, @html_attributes[:class]),
                           role: "status", "aria-busy": "true", "aria-label": t(".loading"))
  end

  def bars
    lines = Array.new(@lines) { tag.div(class: bar(LINE_CLASSES)) }
    fields = Array.new(@fields) do
      tag.div(class: FIELD_CLASSES) do
        tag.div(" ", class: bar(FIELD_LABEL_CLASSES)) + tag.div(" ", class: bar(FIELD_INPUT_CLASSES))
      end
    end
    safe_join(lines + fields)
  end

  # A card pulses as one, so its border and its bars fade together.
  def bar(classes) = @card ? classes : "#{classes} #{PULSE_CLASSES}"
end
