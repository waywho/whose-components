# frozen_string_literal: true

class Whose::SkeletonComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  def default
    skeleton_component
  end

  def five_lines
    skeleton_component(lines: 5)
  end

  def one_field
    skeleton_component(fields: 1)
  end

  def card
    skeleton_component(card: true, lines: 1, fields: 1)
  end

  def in_a_card
  end
end
