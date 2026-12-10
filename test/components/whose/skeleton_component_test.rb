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

  def test_skeleton_lines_and_fields_use_the_skeleton_color
    render_inline(Whose::SkeletonComponent.new(lines: 1, fields: 1))

    assert_selector "[role=status] div.bg-skeleton", count: 3
  end

  def test_skeleton_and_card_skeleton_stay_hidden_for_300ms_so_a_fast_load_shows_no_flash
    render_inline(Whose::SkeletonComponent.new)
    assert_selector "[role=status].starting\\:invisible.delay-300.transition-\\[visibility\\]"

    render_inline(Whose::SkeletonComponent.new(card: true))
    assert_selector "[role=status].starting\\:invisible.delay-300.transition-\\[visibility\\].motion-safe\\:animate-pulse"
  end

  def test_skeleton_passes_html_attributes
    render_inline(Whose::SkeletonComponent.new(id: "posts", class: "mt-4"))

    assert_selector "#posts.mt-4[role=status]"
  end

  def test_skeleton_rejects_fewer_than_one_line
    assert_raises(ArgumentError) { Whose::SkeletonComponent.new(lines: 0) }
  end

  def test_skeleton_renders_given_number_of_fields_in_place_of_lines
    render_inline(Whose::SkeletonComponent.new(fields: 2))

    assert_selector "[role=status] > div", count: 2
    assert_selector "[role=status] > div > div", count: 4
  end

  def test_skeleton_field_has_the_box_of_a_text_field
    render_inline(Whose::SkeletonComponent.new(fields: 1))

    assert_selector "[role=status] > div > div.border.px-3.py-1\\.5.text-sm.bg-skeleton.motion-safe\\:animate-pulse", count: 1
  end

  def test_skeleton_renders_lines_and_then_fields
    render_inline(Whose::SkeletonComponent.new(lines: 1, fields: 1))

    assert_selector "[role=status] > div:first-child.h-4"
    assert_selector "[role=status] > div:last-child > div", count: 2
    assert_selector "[role=status] > div", count: 2
  end

  def test_skeleton_rejects_fewer_than_one_field
    assert_raises(ArgumentError) { Whose::SkeletonComponent.new(fields: 0) }
  end

  def test_card_skeleton_draws_a_card_with_a_heading_bar_above_its_lines_and_fields
    render_inline(Whose::SkeletonComponent.new(card: true, lines: 1, fields: 1))

    assert_selector "[role=status].rounded-box.border.bg-surface", count: 1
    assert_selector "[role=status] > div.border-b > div.bg-skeleton", count: 1
    assert_selector "[role=status] > div.p-4 > div", count: 2
  end

  def test_card_skeleton_pulses_as_one
    render_inline(Whose::SkeletonComponent.new(card: true, lines: 1, fields: 1))

    assert_selector "[role=status].motion-safe\\:animate-pulse"
    assert_no_selector "[role=status] .motion-safe\\:animate-pulse"
  end
end
