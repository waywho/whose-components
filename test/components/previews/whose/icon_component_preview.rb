# frozen_string_literal: true

class Whose::IconComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  def default
    icon_component("check")
  end

  def sizes
    render_with_template
  end

  def undo_and_redo
    render_with_template
  end

  def all_icons
    render_with_template(locals: { names: Whose::IconComponent::NAMES.sort })
  end
end
