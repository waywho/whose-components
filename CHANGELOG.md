# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
### Changed
- The `CLAUDE.md` of a new app says that a person must act after the sign-in, and that the test checks the result of that action. A test that only checks the content of a page belongs in a component test or a view test.
- A test that needs a browser for another reason, such as the size of a printed page, is an exception. It needs a comment with the reason.
- These rules also apply to this repo, because its `CLAUDE.md` includes the same file.

## [0.6.12] - 2026-12-27
### Changed
- The template removes the version constraints that `rails new` writes for `pg`, `puma`, `bcrypt` and `image_processing`. Rails 8.1.4.1 writes `gem "image_processing", "~> 1.2"`, and the newest release is 2.3.1.
- The template writes `gem "pagy"`. Before, it wrote `gem "pagy", "~> 43"`.
- The tooltip uses `position-area` for its position. With too little space on one side, it goes to another side.
### Fixed
- The edge of the window no longer cuts off a tooltip, for example in the last column of a table.
- A page can add rows with JavaScript from one `<template>`. The tooltip of the first new row no longer shows at the last new row.
- A long tooltip in a cell with `whitespace-nowrap` now wraps inside its box.
- A button with a tooltip keeps a given `"aria-describedby"`.
- The README now says that a `minmax(0, …)` column can still cover the next column when it shrinks to nothing. The text of 0.6.11 was wrong about this. Give such a column a minimum, for example `minmax(8rem, 2fr)`.

## [0.6.11] - 2026-12-27
### Changed
- In a `minmax(0, …)` column that shrinks to nothing on a phone, each character now goes on its own line. Before, the text covered the next column. Give such a column a minimum, for example `minmax(8rem, 2fr)`.
- The README now explains two effects of version 0.6.10. Chinese text in a cell can still break between any two characters, so a short Chinese text that must stay on one line needs `width: "max-content"`. Text with the class `truncate` inside a cell makes an `auto` column as wide as the full text, and `row.with_cell(class: "min-w-0")` cuts the text off.
### Fixed
- A long word in the plain text of a cell no longer covers the next column. In a column with its own minimum, such as `minmax(8rem, 2fr)`, the word now breaks.
- A long Chinese column title in such a column no longer covers the next title. Version 0.6.10 caused this fault.

## [0.6.10] - 2026-12-27
### Changed
- An `auto` column of `table_component` is never narrower than its longest word or its button. A table with too little space scrolls sideways sooner than before.
- A `minmax(0, …)` column gets less space than before in a narrow table, because the `auto` columns keep their width. Give such a column a minimum, for example `minmax(8rem, 2fr)`.
### Fixed
- The text of a cell no longer covers the next column in a narrow table.
- The header background and the row lines no longer stop before the end of the table.
- A Chinese column title no longer breaks inside a word, such as 版本.

## [0.6.9] - 2026-12-27
### Added
- `Whose::IconButtonComponent`: a square button with only an icon, for example `icon_button_component(icon: "trash", label: "Delete", variant: :danger)`. `label:` is necessary. It is the name for screen readers and the tooltip. The button is as high as a `button_component` of the same size.
- `tooltip:` on `Whose::ButtonComponent`. It takes a text, or the options of `tooltip_component`, for example `tooltip: { text: "Save the draft", placement: :right }`.
### Changed
- The tooltip uses CSS anchor positioning with `position: fixed`. An app that finds the tooltip by the class `group`, `group-hover:visible` or `absolute` must use `role="tooltip"` in its place.
### Fixed
- The frame of a table or a list no longer cuts off a tooltip.
- A tooltip no longer stays open after a mouse click on its element. The keyboard focus still opens it.
- A tooltip no longer opens when the pointer is on an outer element that has the class `group`, such as an open `collapsible_message_component`.

## [0.6.8] - 2026-12-27
### Added
- `--whose-secondary-hover`: the fill of the secondary button on hover. It is `--whose-accent-soft` unless the theme sets it.
- `--whose-secondary-hover-text`: the text of the secondary button on hover. It is `--whose-accent-text` unless the theme sets it.
- `--whose-secondary-hover-border`: the edge of the secondary button on hover. It is `transparent` unless the theme sets it.
### Changed
- The secondary button no longer uses `hover:opacity-90`. On an almost white button, that hover was not visible. The default hover is now the same as the hover of the `invisible` button. Every app that uses the gem gets it after an update.

## [0.6.7] - 2026-12-24
### Added
- A merge rule in the `Workflow` section of the app template's `CLAUDE.md`. If the owner did not ask for the merge, Claude gives the pull request link. Claude then asks for confirmation before it merges. Auto-merge follows the same rule.
- The template copies `bin/cred-edit` into each new app, with its execute bit. The script is the same as `bin/cred-edit` in `hub`, `site` and `deployer`.
- The README says how to run `bin/cred-edit`.
- Theme tokens `--whose-info` and `--whose-info-soft` (sky 700/100 in light mode, sky 300/950 in dark mode), with the classes `bg-info-soft`, `border-info` and `text-info`.
- `variant: :info` on `message_component`, with the `info` icon and `role="status"`.
- `collapsible_message_component(title:, variant: :neutral, expand_label: nil, collapse_label: nil, **html_attributes)`. The box is closed on load. By default, a chevron on the right turns when the box opens. With `expand_label:`, a text link shows in place of the chevron, and `collapse_label:` shows while the box is open. Without `collapse_label:`, the box shows `expand_label:` in the two states.
- Lookbook previews for the collapsible message and the info message.
### Changed
- Claude commits each completed task after a full review, without a request. It keeps the commits local, and pushes once when the branch is complete or when the owner asks.
- A cloud session also pushes its branch before it ends. Commits that are only in the cloud session can be lost.
- The `ci`, `release` and `publish` workflows use Ruby 4.0.10, not 4.0.9.
- The README says that CI uses Ruby 4.0.10. Before, it said 3.4.7.
- `info` and `info-soft` are in the theme colour list of `Whose.merge_classes`.
### Security
- Rails goes from 8.1.4 to 8.1.4.1.
- `websocket-driver` goes from 0.8.2 to 0.9.2, and `websocket-extensions` from 0.1.5 to 0.3.0.
- `rack` goes from 3.2.7 to 3.2.9. This replaces the Dependabot PR #62, which stops at 3.2.8.
- `puma` goes from 8.0.2 to 8.2.0. `bundler-audit` reported it.
- `nokogiri` goes from 1.19.4 to 1.19.7, `loofah` from 2.25.2 to 2.25.3, `rails-html-sanitizer` from 1.7.1 to 1.7.2, and `addressable` from 2.9.2 to 2.10.0.
- A closed box has the same padding at the top and at the bottom. The `<details>` element gets `block gap-0 p-0` merged over the message base classes, and the padding is on the summary and on the body. In Chrome, a closed box measures 50 px with a 48 px summary.
- The dark mode colours: I checked the previews in Chrome with the dark colour scheme. The info box is sky 950 with a sky 300 border and icon.

## [0.6.6] - 2026-12-15
### Added
- `combobox_component(label:, options:, **html_attributes)`. The HTML attributes, such as `name:`, `value:` and `data:`, go to the input.
- An option can have other words that find it: `["ChatGPT", ["gpt", "openai"]]`.
- The list has the full width of the field. It closes when a person types the full name of an option, presses Escape or leaves the field.
- The arrow keys mark an option, and Enter picks it. The roles and ARIA attributes follow the combobox pattern.
- The input sends an `input` event when a person types and when a person picks an option.
- The `whose-combobox` Stimulus controller. The gem needs its own, because a browser draws the `<datalist>` list with no regard for our style, and `@stimulus-components` has no combobox.

## [0.6.5] - 2026-12-10
### Added
- The app template flag `--include-hosts`. It writes `config/hosts.yml` with the blocks `test`, `development`, `staging` and `production`, and loads it into `config.x.hosts`.
- Add --include-hosts to the app template
### Changed
- **Horizontal nav:** the active item has no background. It keeps the accent text colour, and all items stay at weight 600.
- **Side nav heading:** League Spartan (`font-display`), 16px, weight 600, capitals, main text colour. Before, it was Open Sans, 12px, grey.
- **Side nav links:** weight 400, and the selected link is 600 with the soft accent background.
- The phone menu and the vertical and bottom navs do not change.

## [0.6.4] - 2026-12-10
### Added
- `Whose::DropdownComponent` and the `dropdown_component` helper: `dropdown_component(label:) { |dropdown| dropdown.with_item(label:, href:, active:) }`.
- The list uses the HTML `popover="auto"` attribute, so the browser opens it, and closes it on Esc or a click outside.
- CSS anchor positioning puts the list under its button. It uses `anchor()`, not `position-area`, because Firefox supports `position-area` only partly. Each dropdown gets its own anchor name in an inline `style`.
- The active item gets `aria-current="page"` and the soft accent background.
- The button uses `icon_component` with `caret-down`.
### Changed
- The README lists `dropdown_component` with the other helpers.

## [0.6.3] - 2026-12-10
### Added
- `orientation: :side`: a column with a line on its right side, hidden below `md`, with no menu button. Its `label:` shows as a small upper-case heading and is the `aria-label` of the nav.
- `label:` on `Whose::NavComponent`. It replaces "Main" as the `aria-label` for every orientation.
- `item.with_item(label:, href:)` on a nav item. The sub-items show nested under their item in the offcanvas menu only, through `in-[dialog]:flex`. The bar hides them.
### Changed
- The `menu?` check lists `:horizontal` and `:vertical` instead of excluding `:bottom`.

## [0.6.2] - 2026-12-10
### Changed
- Give inputs 14px text and buttons the Primer padding

## [0.6.1] - 2026-12-09
### Added
- `--whose-secondary`: the fill of the secondary button. It is `--whose-subtle` unless the theme sets it.
- `--whose-secondary-border`: the edge of the secondary button. It is `--whose-field-border` unless the theme sets it.
- The Tailwind names `bg-secondary` and `border-secondary-border`.
- `icon_component(name, size: :md, label: nil, **html_attributes)` renders a Phosphor icon as an inline SVG in the text color. The sizes are `:sm`, `:md` and `:lg`. An unknown name or size raises `ArgumentError`.
- 186 Phosphor icons in `vendor/icons/`: the regular and fill icons that `simply_layout` uses, plus `arrow-counter-clockwise` (undo) and `arrow-clockwise` (redo). They come from `phosphor-icons/core`, and `vendor/icons/LICENSES` holds their MIT license.
- An icon without `label:` has `aria-hidden="true"`. An icon with `label:` has `role="img"` and an `aria-label`.
- Lookbook previews for the sizes, undo and redo buttons, and all icons.
### Changed
- The secondary button uses `hover:opacity-90` on hover, as the primary and danger buttons do. Before, the hover fill was `--whose-border`.
- `message_component` shows Phosphor icons from `icon_component` in place of its own SVG paths: `info`, `check-circle`, `warning-octagon` and `warning`.
### Removed
- The test `test_secondary_button_has_a_subtle_background`. It asserted only the class `bg-subtle`.
- The class `bg-subtle` from the selector in `test_button_accepts_string_variant_and_size`.

## [0.6.0] - 2026-12-09
### Added
- A "Fonts" section in `README.md`. It lists the two font tokens and the weights an app loads for each: `--whose-font-sans` 400 and 600, `--whose-font-display` 600.
### Changed
- Buttons, form labels, table column headers, card headers, list row titles and nav items change from `font-medium` (500) to `font-semibold` (600).
- The badge is 400. It has no weight class.
- The default button size `md` is `text-sm`, not `text-base`. The sizes `sm` and `md` now differ only in padding.
- `label_spacer` in `lib/whose/components/form_builder.rb` follows the label weight, so inline rows still line up.
- `test_button_accepts_string_variant_and_size` checks `px-3` in place of `text-sm`, because `md` is now also `text-sm`. `px-3` is the class that only `sm` has.
### Fixed
- An app that loads only 400 and 600 of its body font, like the Launchd brand, no longer shows 500 text at 400.

## [0.5.3] - 2026-12-07
### Added
- `Whose::MessageComponent` and the helper `message_component`. It renders a row with an icon and the content of the block.
- `variant:` is `:neutral` (default), `:positive`, `:negative` or `:warning`. An unknown variant raises `ArgumentError`.
- A `:negative` message has `role="alert"`. The other variants have `role="status"`.
- With no content, the component renders nothing.
- Two Lookbook previews and a "Messages" section in `README.md`.
### Changed
- The generator test and the command example in `CLAUDE.md` use `Avatar` as the example name. `Message` is now a class that exists, and the generator refuses such a name.
### Removed
- The test `test_a_row_is_a_subgrid_over_all_columns` of `Whose::TableRowComponent`. It asserted only the classes `grid`, `grid-cols-subgrid` and `col-span-full`.
- The classes `grid-cols-subgrid` and `col-span-full` from the row group selector in the `Whose::TableComponent` test.
- The classes `hidden`, `only:block` and `col-span-full` from the empty row selector. The test is now `test_the_empty_text_is_a_row_in_the_row_group`.
- The classes `grid-cols-subgrid` and `px-4` from the HTML attributes test of the row. The classes that the caller passes (`bg-subtle`, `text-right`) stay.

## [0.5.2] - 2026-12-07
### Added
- `--whose-box-border`: the edge of a card, a list, a table, the card skeleton and a modal. It is `--whose-border` unless the theme sets it.
- `--whose-box-shadow`: the shadow of a card, a list, a table and the card skeleton. It is `none` unless the theme sets it.
- `--whose-field-border`: the edge of an input, a select, a checkbox, a radio button and the secondary button. It is `--whose-border` unless the theme sets it.
- The Tailwind names `border-box-border`, `shadow-box` and `border-field-border`.
- A README part that shows how to set a shadow and no border.
### Changed
- `--whose-border` is now only for the lines inside a box and the nav line.

## [0.5.1] - 2026-12-07
### Added
- `Whose::PaginationComponent` accepts a Pagy 9 object. It then calls the `pagy_info` and `pagy_nav` helpers of `Pagy::Frontend`, which the app includes in `ApplicationHelper`.
- The CSS for the page links also applies to the Pagy 9 markup (`nav.pagy.nav`, and `a.gap` for the gap).
### Changed
- Nothing changes for an app with Pagy 43. The component finds the Pagy version from the pagy object: only Pagy 43 has `series_nav` on it.
- Tests: 2 new component tests. The gem bundle has Pagy 43 only, so the tests use a stand-in for the Pagy 9 object and for the two helpers. The first check with a real Pagy 9 is in `launchdhq/site`.
- `table_component(pagy:)` has the default `pagination: :both`. Before, the default was `:top`. `pagination: :top` and `pagination: :bottom` still show one pagination.
- The "pagination" preview of the table starts with `both`.
- Tests: one new component test for the default. The component test "shows one pagination with the count above the rows" expected one pagination by default, and it now gives `pagination: :top`.
- `CLAUDE.md` has a new rule: a component with component tests gets no system test. The system tests are only for a component with behaviour that needs JavaScript in a browser.
### Removed
- The system test of the table (`test/system/whose/table_component_test.rb`), because of the new rule. It had 4 tests:
- No test now checks the subgrid layout in a browser.

## [0.5.0] - 2026-12-07
### Added
- Base rules for the heading sizes: `h1` is `text-2xl`, `h2` is `text-xl`, `h3` is `text-lg`, each with `font-semibold`.
- A "Type and spacing" section in `README.md`.
### Changed
- Body text is `text-base` (16px), not `text-sm`, in the modal, the offcanvas, the list row title, the flash and the nav item.
- A form field in a modal took the 14px of its wrapper. It is now 16px, the same as on a page.
- The table cells are `text-base`, and the column headers are `text-sm`.
- The pagination links are `1rem`.
- The page header and the dialog header take their size from the base layer. The dialog title goes from 18px to 20px.
- The title bar of the card skeleton has the size of an `h2`. A card keeps its height when the content replaces the skeleton.
- The 6 auth views have no size class on their `h1`. The title goes from 18px to 24px.

## [0.4.5] - 2026-12-07
### Added
- `Whose::TableComponent` (`table_component`): a CSS grid with ARIA table roles. Each `with_header` adds one column. Its `width:` is a grid track, and the default is `auto`. A table with no header raises `ArgumentError`.
- `Whose::TableRowComponent` (`table_row_component`): one row with `with_cell` slots. A row is a subgrid over all columns, so its cells line up with the headers. The row is a real box, so it can have its own border and hover colour. An app can render one row alone in a Turbo Stream.
- The rows are the content of the table, in an element with the `id` of the table. `turbo_stream.prepend "actions", action` adds a row.
- `table_component(pagy:, item_name:)` shows one `pagination_component` above the rows, in an element with the id `<table id>_pagination`. A Turbo Stream can replace it there.
- `table_component(pagination: :bottom)` puts the pagination below the rows, and `pagination: :both` puts it above and below. The default is `:top`. The one below the rows has the id `<table id>_pagination_bottom`. An unknown value raises `ArgumentError`.
- `table_component(empty: "No actions yet.")` shows the text when the table has no row. CSS shows it, also after a Turbo Stream removes the last row.
- `pagination_component(item_name: "action")`: the name of one item for the count text.
- Lookbook previews for the table ("default", "pagination", "empty") and for the row. The "pagination" preview takes two params in Lookbook: the place (`top`, `bottom`, `both`) and the item count.
### Changed
- `Whose::PaginationComponent` shows the count text of Pagy on the left. Examples: "5 actions" and "actions 21-30 of 95 in total", after the first word of Pagy. The page links are on the right.
- `Whose::PaginationComponent` now renders also when there is one page. It then shows the count and no page links. Before, it rendered nothing.
- Tests: 15 new component tests and 4 system tests. A system test checks in a browser that the cells of each row start where their header starts. I removed the test "renders nothing for one page", because the component now shows the count there.
### Security
- The pagination component escapes `item_name`, because Pagy puts it into HTML without an escape.

## [0.4.4] - 2026-12-05
### Changed
- The skeleton and the card skeleton get `transition-[visibility] delay-300 starting:invisible`. The `@starting-style` rule hides the skeleton when it enters the page. The visibility transition then shows it after 300 ms.
- The pulse animation still runs. A headless Chrome check showed the skeleton hidden at 100 ms and visible at 600 ms, also with `animate-pulse`.
- Tests: a new component test checks the three classes on the skeleton and on the card skeleton.
### Fixed
- A lazy frame that loads fast no longer shows a skeleton for a moment before its content.

## [0.4.3] - 2026-12-03
### Added
- `skeleton_component(fields: 1)` draws a form field shape: a label bar one third wide and a bar with the box of a text field. The field shape is 66 px high, the same as a real text field with its label. The page sets the width with a class when its field is narrower.
- `lines:` and `fields:` work together. The lines come first. Without either option, the skeleton draws 3 lines, as before.
- `skeleton_component(card: true, ...)` draws the card border, the heading divider and a heading bar around the lines and fields. The whole card pulses as one, so the border and the bars fade together.
- The theme variable `--whose-skeleton` and the `bg-skeleton` class. It is `--whose-border` unless the theme sets it.
- Lookbook previews "one field" and "card".
### Changed
- The skeleton bars use `bg-skeleton` in place of `bg-border`. With the default theme they look the same.
- Hub will use `skeleton_component(card: true, lines: 1, fields: 1)` for the Secrets card of the app page. The old skeleton had 2 thin lines inside the card, and the card grew when the secrets arrived.
- Tests: 6 new component tests for `fields:`, `card:` and the colour. The test "lines use the border color" is replaced by "lines and fields use the skeleton color".

## [0.4.2] - 2026-12-02
### Changed
- The lines of `Whose::SkeletonComponent` use `bg-border` in place of `bg-subtle`. In the default theme this is stone-200 in light mode and stone-700 in dark mode.
- On the hub apps page, the `bg-subtle` lines were almost the same color as the page background.
- Tests: a new test checks the `bg-border` class. The pulse test now checks only the pulse class.
- The Lookbook preview "in a card" shows the lines clearly in light mode and in dark mode.

## [0.4.1] - 2026-12-01
### Added
- A pointer cursor on `button`, `[role=button]`, `summary`, `select` and `label[for]`, and a `not-allowed` cursor on `:disabled`.
- `color-scheme: light dark` on `:root`, so scrollbars and native inputs follow dark mode.
- `accent-color` from the theme accent for checkboxes, radios and ranges.
- Selected text uses `bg-accent-soft` and `text-fg`. Headings use `text-balance`.
- When the user asks for reduced motion, transitions and animations end almost at once. The rule is outside every CSS layer, so it also stops utilities such as `transition-colors`.
- A rule in the `Pull requests` section of `CLAUDE.md`: do not edit `CHANGELOG.md`. Write the changes under the headings of the pull request description.

## [0.4.0] - 2026-12-01
### Added
- Two rules in the `Views` section of `lib/templates/app/CLAUDE.md.tt`. Style with Tailwind classes or a component. Write a custom CSS rule only when no class can reach the element, and use `@apply` in it.
- The repo's `CLAUDE.md` imports this file, so the rules apply to the gem too.
### Changed
- `busy_text:` on `Whose::ButtonComponent` is now `submits_with:`, the name of Turbo's `data-turbo-submits-with`.
- Rename busy_text to submits_with on ButtonComponent

## [0.3.1] - 2026-11-29
### Added
- `publish.yml` publishes the gem to RubyGems on each `v*` tag push. The deploy key pushes the release tag, so the push starts the workflow.
- `publish.yml` also runs by hand with a tag input. This publishes `v0.3.0`, which the first publish missed.
- A rule in the `Pull requests` section of `CLAUDE.md`: a new component or a new option on a component gets the `patch` label, although it is a new feature.
- `Whose::SkeletonComponent` and the `skeleton_component` helper: pulsing bars (3 by default, set with `lines:`) with `role="status"` and a "Loading" label. No pulse when the user asks for reduced motion.
- `busy_text:` on `Whose::ButtonComponent`. It sets `data-turbo-submits-with`, so Turbo shows the text on a submit button while the form sends.
- A `turbo-frame` with `aria-busy="true"` dims to 60% opacity in `engine.css`.
- A `Turbo` section in the app template's `CLAUDE.md.tt`: use frames and streams for partial updates, and show a loading state.
### Changed
- `release.yml` only releases and tags. It has no publish step and no `id-token` permission.
- The publish uses `rubygems/configure-rubygems-credentials@v2.2.0` with `owner` from the `RUBYGEMS_OWNER_ID` repository variable. RubyGems needs the owner for the first push of a new gem.
### Fixed
- The first publish of `0.3.0` failed, because the workflow did not name the owner account.

## [0.3.0] - 2026-11-26
### Added
- The release workflow publishes the gem to RubyGems after each release. It uses trusted publishing, so no API key is stored.
- The gemspec has a `changelog_uri` and requires MFA for pushes.
### Changed
- The system tests use Cuprite, as `hub` does. `selenium-webdriver` is gone from the Gemfile.
- **Cause:** Capybara 3.40.0 resets each session with the CDP command `Storage.clearDataForOrigin` and `origin: "*"`. Chrome 158 rejects it with "* is not a valid URL". The fix is upstream as teamcapybara/capybara#2865, not released.
- The GitHub runner image `20261122.9.1` has Chrome 158, so every system test failed on it, also on `main`.
- The nav test resizes with `page.current_window.resize_to`. The modal test clicks outside with the Cuprite mouse.
- **Breaking:** the users column `email_address` is now `email` (#69). The params are `user[email]` and `email`. An app must rename its column and update its forms. Version 0.2.1 already had this change, but its changelog did not list it.
- A new app from the template takes the gem from RubyGems, not from GitHub.
- The README installs the gem with `gem "whose-components", "~> 0.3"`.
### Fixed
- The gem packs only files that git tracks. Before, it packed all of `vendor/`, which in CI also holds the installed gems in `vendor/bundle`.

## [0.2.1] - 2026-11-26
### Changed
- Check the version format, not one version
- `select` and `collection_select` hide the browser arrow with `appearance-none`. They draw a chevron SVG in a grid over the field.
- The field gets `pr-10`, so the text does not run under the caret.
- The caret uses `text-fg`, so it follows light and dark mode.
### Fixed
- The browser arrow sat too close to the right border.

## [0.2.0] - 2026-11-15
### Changed
- A class that you pass to a component or a form field replaces a component class that sets the same property.
- Push the release with a deploy key

### Removed
- The `data-flash-type` attribute on flash messages. Select a message by its role: `alert` for an alert, `status` for the other types.

## [0.1.0] - 2026-10-23
### Added
- Components: Badge, Button, Card, Flash, Link, List and ListRow, Modal, Nav and Nav item, Off-canvas, Page header, Pagination, Tooltip, and the form field.
- View helpers for every component, and `whose_form_with` with a form builder that wraps fields in the field component. Layouts: vertical, horizontal and inline. Labels: visible or placeholder.
- Form fields for the typed inputs, selects, checkboxes, toggles and file fields. `collection_radio_buttons` renders one radio group.
- Field error messages in plain English, which an app can change in its locale.
- A Tailwind theme with dark mode and CSS variables for brand color, fonts and radius.
- Stimulus controllers for dialogs, notifications and password visibility.
- Email-and-password auth: sign-in, sign-up, email confirmation, password reset, sessions, rate limits and mailers. The auth never shows whether an email address has an account.
- Generators: `whose:components:install [--auth]` and `whose:components:views`.
- An app template for `rails new` with the flags `--auth`, `--no-auth`, `--root controller#action` and `--component-gem-path`. It makes the first commit and prints the GitHub steps.
- `bin/install-railsrc` writes the template defaults into `~/.railsrc`.

[Unreleased]: https://github.com/waywho/whose-components/compare/v0.6.12...HEAD
[0.6.12]: https://github.com/waywho/whose-components/compare/v0.6.11...v0.6.12
[0.6.11]: https://github.com/waywho/whose-components/compare/v0.6.10...v0.6.11
[0.6.10]: https://github.com/waywho/whose-components/compare/v0.6.9...v0.6.10
[0.6.9]: https://github.com/waywho/whose-components/compare/v0.6.8...v0.6.9
[0.6.8]: https://github.com/waywho/whose-components/compare/v0.6.7...v0.6.8
[0.6.7]: https://github.com/waywho/whose-components/compare/v0.6.6...v0.6.7
[0.6.6]: https://github.com/waywho/whose-components/compare/v0.6.5...v0.6.6
[0.6.5]: https://github.com/waywho/whose-components/compare/v0.6.4...v0.6.5
[0.6.4]: https://github.com/waywho/whose-components/compare/v0.6.3...v0.6.4
[0.6.3]: https://github.com/waywho/whose-components/compare/v0.6.2...v0.6.3
[0.6.2]: https://github.com/waywho/whose-components/compare/v0.6.1...v0.6.2
[0.6.1]: https://github.com/waywho/whose-components/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/waywho/whose-components/compare/v0.5.3...v0.6.0
[0.5.3]: https://github.com/waywho/whose-components/compare/v0.5.2...v0.5.3
[0.5.2]: https://github.com/waywho/whose-components/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/waywho/whose-components/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/waywho/whose-components/compare/v0.4.5...v0.5.0
[0.4.5]: https://github.com/waywho/whose-components/compare/v0.4.4...v0.4.5
[0.4.4]: https://github.com/waywho/whose-components/compare/v0.4.3...v0.4.4
[0.4.3]: https://github.com/waywho/whose-components/compare/v0.4.2...v0.4.3
[0.4.2]: https://github.com/waywho/whose-components/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/waywho/whose-components/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/waywho/whose-components/compare/v0.3.1...v0.4.0
[0.3.1]: https://github.com/waywho/whose-components/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/waywho/whose-components/compare/v0.2.1...v0.3.0
[0.2.1]: https://github.com/waywho/whose-components/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/waywho/whose-components/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/waywho/whose-components/releases/tag/v0.1.0
