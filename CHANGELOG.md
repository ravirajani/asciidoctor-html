## [Unreleased]

## [0.1.0] - 2025-06-09

- Initial release

## [0.1.1] - 2025-06-29

- Add custom olist conversion.
- Automatic processing of reftexts based on block numbering scheme.
- Automatic processing of anchor reftexts based on list item labels.

## [0.1.2] - 2025-06-29

- Allow for override reftext in list item anchor.

## [0.1.3] - 2025-07-27

- Many more custom conversions of AsciiDoc contexts.
- Add adoctohtml executable.

## [0.1.4] - 2025-07-27

- Support for single page site.

## [0.1.5] - 2025-07-27

- CSS adjusted to handle single page site.

## [0.1.6] - 2025-07-29

- CSS improvements.
- Added conversion of tables and literal blocks.
- Support for shifted ordered lists.
- Generation of XML sitemap.
- New favicon.

## [0.1.7] - 2025-08-06

- Completion of documentation.
- Upgrade to MathJax v4.
- Fix scrolling bugs on mobile.
- CSS improvements.
- {parskip} and {dollar} document attributes.
- SmallCaps macro.
- Support for inlining SVGs.
- CLI now copies assets from srcdir to outdir.
- Pagination links at the bottom of content.

## [0.1.8] - 2025-08-06

- Hide paginator on single page website.
- Add description meta tags to docs pages.

## [0.1.9] - 2025-08-07

- Changed unmarked list role to an option.
- Roomy table option.

## [0.1.10] - 2025-08-08

- Removed sc macro.
- The text macro adds support for semantic inline text formatting as well
  as SmallCaps and other styles.
- Some documentation improvements.

## [0.1.11] - 2025-08-10

- Added continue attribute for ordered lists.

## [0.1.12] - 2025-08-10

- Added vendor prefixes according to Bootstrap's browserslist file.
- Added kbd HTML element to text macro.

## [0.1.13] - 2025-08-11

- Removed par space after citation in popover.
- Improved CSS rules for roomy lists.

## [0.1.14] - 2025-08-12

- Copyright date generated on client.
- Multiple authors and support for AsciiDoc Author Line.

## [0.1.15] - 2025-08-12

- Full-text search client-side with lunr.js.

## [0.1.16] - 2025-08-12

- Improved search functionality.

## [0.1.17] - 2025-08-13

- Search will now include all text content of page, not just text
  within preamble and sections with IDs.

## [0.1.18] - 2025-08-13

- Replace list shift attribute with markers attribute.

## [0.1.19] - 2025-08-13

- Ensure delimiter is properly escaped in marker format string.

## [1.0.0] - 2025-08-18

- Lock down versions of dependencies.
- Support nested text macros.
- Improved copy-to-clipboard functionality.

## [1.0.1] - 2025-08-20

- Fixes bug where callouts were not being displayed.

## [1.0.2] - 2025-08-22

- Better loading behaviour of search page.

## [1.0.3] - 2025-09-21

- Minor stylesheet update: margins.

## [1.0.4] - 2025-09-24

- Better margins for callout lists.
- crossorigin attribute on webmanifest.

## [1.0.5] - 2025-09-26

- Use jsdelivr for lunr.js to fix slow loading of search page.

## [1.0.6] - 2025-09-26

- Correct placement of additional scripts inside head tag.

## [1.0.7] - 2025-10-21

- Add styles for print media.
- Include footnotes at bottom of page for consistency with print output and
  to make search results less confusing.
- Update Asciidoctor to version 2.0.25.

## [1.0.8] - 2025-11-02

- More robust anchor scrolling on page load.
- Inside list option.
- Relative list option.

## [1.0.9] - 2025-12-10

- Relative section numbering.
- Update Asciidoctor to v2.0.26

## [1.0.10] - 2026-03-13

- Set MathJax property displayOverflow = linebreak.

## [1.1.0] - 2026-03-15

- Allow splitting of sections into multiple pages.

## [1.1.1] - 2026-03-15

- Bugfix: paginator now updates after switching to single page from multi.

## [1.1.2] - 2026-03-19

- Print version from adoctohtml script.
- Show/hide multipage toggle based on existence of subnav.

## [1.1.3] - 2026-03-21

- CSS tweak of margin below chapter title.

## [1.1.4] - 2026-03-21

- Prepend srcdir to filenames so script works outside srcdir as it should.

## [1.1.5] - 2026-03-28

- Add breadcrumb to multipage sections.

## [1.1.6] - 2026-04-12

- Better handling of multi-section functionality in a single chapter site.

## [1.1.7] - 2026-05-13

- More informative pagination.

## [1.1.8] - 2026-05-27

- Remove auto-bracketing of title suffix in example blocks.

## [1.1.9] - 2026-05-29

- Fix bug where breadcrumb was not visible in dark mode.

## [1.1.10] - 2026-06-08

- Change layout so header text is aligned with content.

## [1.1.11] - 2026-06-08

- Thicker header font.

## [1.1.12] - 2026-06-10

- Grid header background.

## [1.1.13] - 2026-07-06

- Fix multipage paginator loading glitch.
- Flat header background.

## [2.0.0] - 2026-07-13

- Presentation view mode.
- Subnav block macro.

## [2.0.1] - 2026-07-13

- Scroll with up/down arrows as soon as (multi)page loads.

## [2.0.2] - 2026-07-15

- Added target parameter to subnav macro.

## [2.0.3] - 2026-07-15

- Always scroll to top of slide on flip.

## [2.1.0] - 2026-07-25

- Add live attribute for dynamic presentations.

## [2.1.1] - 2026-08-10

- Add JupyterLite integration.

## [2.1.2] - 2026-08-11

- Fix bug with location of jupyterlite build script.

## [2.1.3] - 2026-08-14

- Add unnumbered option.
- Add live svg example to docs.

## [2.1.4] - 2026-08-16

- Added tabbed description lists.
- Better handling of pagestyle multi when there aren't enough sections.

## [2.1.5] - 2026-08-18

- Add unstyled option for example blocks.
- Move site.webmanifest to webroot.
- Update docs to use Parcel for live previews.

## [2.1.6] - 2026-08-19

- Adjusted the h tags to align with new css responsive font sizes for headings.
- Update docs to use browser sync for live preview since Parcel is too buggy.

## [2.1.7] - 2026-08-21

- Avoid invalid ordering of h levels by making block titles divs styled as headings.
- Add cache busting support.
- Include expandable subnavs for each chapter in the navigation sidebar.

## [2.2.0] - 2026-08-26

- JupyterLite repl url configurable, but build should be a separate process.
- Some CSS tweaks.

## [2.2.1] - 2026-08-26

- Rename JupyterLite CSS file.

## [2.2.2] - 2026-08-26

- Implement presentation visibility roles.
- Add pandoc process to setup script.

## [2.2.3] - 2026-08-27

- Footnotes grouped by section and visible only in presentation and print modes.

## [2.2.4] - 2026-08-28

- Updated live eye icon and some css tweaks.

## [2.2.5] - 2026-09-05

- CSS tweaks.

## [2.2.6] - 2026-11-02

- Anchors on section headings.
- Bugfix: linking to element not within section in multipage view.

## [2.2.7] - 2026-11-02

- Adjust mathjax config so there is more vertical space between lines in displaymath
  with automatic line breaking.

## [2.2.8] - 2026-11-07

- Lazy typsetting of MathJax in multi mode to improve page load time.

## [2.2.9] - 2026-11-10

- Stable scrollbar gutter so MathJax can correctly calculate widths for automatic line breaking.

## [2.3.0] - 2026-11-12

- Remove official support for Jupyter cells (mark as experimental).

## [2.3.1] - 2026-11-13

- Fix print view scroll bug.
- Allow setting viewmode via query param.

## [2.3.2] - 2026-11-13

- Set embed style via query param role=embed.

## [2.3.3] - 2026-11-14

- Enable footnotes in preamble and in sectionless doc.

## [2.3.4] - 2026-11-21

- Fix duplicate and wrongly numbered footnotes.
- Increase scollbar contrast.

## [2.3.5] - 2026-11-21

- Fix footnote number regex to handle multiple digits.

## [2.4.0] - 2026-11-24

- Don't show presentation view in dropdown unless the page is "presentation-first".
- Make sure dynamic mathjax typesetting works properly in presentation view.

## [2.4.1] - 2026-11-26

- Apply role class before page loaded when set via query parameter.
- Document viewmode query parameter.

## [2.4.2] - 2026-12-06

- Fix bug: single page site crashing.
- Add relative scope rule to webmanifest.
