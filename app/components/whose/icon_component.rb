# frozen_string_literal: true

class Whose::IconComponent < ViewComponent::Base
  ICONS_PATH = Whose::Components::Engine.root.join("vendor/icons")
  NAMES = Dir.glob("*.svg", base: ICONS_PATH).map { File.basename(it, ".svg") }.to_set.freeze
  SIZE_CLASSES = { sm: "size-4", md: "size-5", lg: "size-6" }.freeze
  SVGS = Concurrent::Map.new

  def self.svg(name) = SVGS.compute_if_absent(name) { ICONS_PATH.join("#{name}.svg").read.strip.freeze }

  def initialize(name, size: :md, label: nil, **html_attributes)
    @name = name.to_s
    raise ArgumentError, "Unknown icon: #{@name.inspect}." unless NAMES.include?(@name)

    @size = size.to_sym
    raise ArgumentError, "Unknown size: #{size.inspect}." unless SIZE_CLASSES.key?(@size)

    @label = label
    @html_attributes = html_attributes
  end

  def call
    self.class.svg(@name).sub("<svg", "<svg #{tag.attributes(attributes)}").html_safe
  end

  private

  def attributes
    accessibility = @label ? { role: "img", aria: { label: @label } } : { aria: { hidden: "true" } }
    { data: { icon: @name }, **accessibility }.deep_merge(@html_attributes).merge(
      class: Whose.merge_classes("shrink-0", SIZE_CLASSES[@size], @html_attributes[:class])
    )
  end
end
