# frozen_string_literal: true

require "test_helper"

class Whose::SkeletonComponentTest < ViewComponent::TestCase
  def test_skeleton_tells_screen_readers_it_is_loading
    render_inline(Whose::SkeletonComponent.new)

    assert_selector "[role=status][aria-busy=true][aria-label='Loading']"
  end

  def test_skeleton_renders_three_lines_by_default
    render_inline(Whose::SkeletonComponent.new)

    assert_selector "[role=status] > div", count: 3
  end

  def test_skeleton_renders_given_number_of_lines
    render_inline(Whose::SkeletonComponent.new(lines: 5))

    assert_selector "[role=status] > div", count: 5
  end

  def test_skeleton_pulses_only_without_reduced_motion
    render_inline(Whose::SkeletonComponent.new)

    assert_selector "[role=status] > div.motion-safe\\:animate-pulse", count: 3
  end

  def test_skeleton_lines_use_the_border_color
    render_inline(Whose::SkeletonComponent.new)

    assert_selector "[role=status] > div.bg-border", count: 3
  end

  def test_skeleton_passes_html_attributes
    render_inline(Whose::SkeletonComponent.new(id: "posts", class: "mt-4"))

    assert_selector "#posts.mt-4[role=status]"
  end

  def test_skeleton_rejects_fewer_than_one_line
    assert_raises(ArgumentError) { Whose::SkeletonComponent.new(lines: 0) }
  end
end
