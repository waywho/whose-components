# frozen_string_literal: true

class Whose::NavComponentPreview < ViewComponent::Preview
  include Whose::ComponentHelper

  PAGES = %i[horizontal vertical bottom side].freeze

  def horizontal
    render_nav(:horizontal)
  end

  def vertical
    render_nav(:vertical)
  end

  def bottom
    render_nav(:bottom)
  end

  def side
    nav_component(orientation: :side, label: "Documents") do |nav|
      nav.with_item(label: "All documents", href: "/rails/view_components/whose/nav_component/side", active: true)
      nav.with_item(label: "pricing", href: "/rails/view_components/whose/nav_component/side?tag=pricing", active: false)
    end
  end

  private

  def render_nav(orientation)
    nav_component(orientation:) do |nav|
      nav.with_brand { "Acme" }
      nav.with_actions { "Sign out" }
      PAGES.each do |page|
        nav.with_item(label: page.to_s.capitalize, href: "/rails/view_components/whose/nav_component/#{page}", active: page == orientation) do |item|
          next unless page == :side

          item.with_item(label: "All documents", href: "/rails/view_components/whose/nav_component/side", active: false)
        end
      end
    end
  end
end
