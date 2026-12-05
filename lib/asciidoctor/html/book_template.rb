# frozen_string_literal: true

require_relative "highlightjs"
require_relative "popovers"
require_relative "sidebar"
require_relative "flip"
require_relative "live"

module Asciidoctor
  module Html
    # The template for the book layout
    module BookTemplate
      MENU_BTN = <<~HTML
        <button type="button" id="menu-btn" class="btn menu fadein"
                aria-expanded="false" aria-controls="sidebar">
          <i class="bi bi-list"></i>
        </button>
      HTML

      def self.nav_item(target, text, content = nil, active: false, line_number: 0)
        if content
          id = target.sub(/\.html$/, "-subnav").tr ".", "-"
          show_class = " show" if active
          subnav = %(<div class="collapse#{show_class}" id="#{id}">\n#{content}\n</div>)
          toggle = <<~HTML
            <button class="btn subnav-toggle#{" collapsed" unless active}"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="##{id}"
                    aria-expanded="#{active ? "true" : "false"}"
                    aria-controls="#{id}">
              <svg xmlns="http://www.w3.org/2000/svg"
                  fill="currentColor"
                  class="caret"
                  viewBox="0 0 8 12">
                <path d="M0 0 L8 6 L0 12 Z"/>
              </svg>
            </button>
          HTML
        end
        active_class = %( class="active") if active
        link = %(<a href="#{target}">#{text}</a>#{toggle})
        live_attr = Utils.line_number_attr(line_number, live: line_number.positive?)
        %(<li#{active_class}#{live_attr}>#{link}#{subnav}</li>\n)
      end

      def self.nav_text(chapprefix, chaptitle)
        return chaptitle if chapprefix.empty?

        %(<div class="nav-mark">#{chapprefix}</div>#{chaptitle})
      end

      def self.appendix_title(chapname, numeral, doctitle, num_appendices)
        numeral = num_appendices == 1 ? "" : " #{numeral}"
        %(<span class="title-prefix">#{chapname}#{numeral}</span>#{doctitle})
      end

      def self.sidebar(nav_items)
        <<~HTML
          <div id="sidebar" class="sidebar">
          <button id="sidebar-dismiss-btn" class="btn dismiss"><i class="bi bi-x-lg"></i></button>
          <nav><ul>
          #{nav_items.join "\n"}
          </ul></nav>
          </div> <!-- .sidebar -->
        HTML
      end

      def self.toggle_button(pagestyle)
        states = {
          single: "single page view",
          multi: "multipage view"
        }
        states[:presentation] = "presentation view (ESC to exit)" if pagestyle == :presentation
        alternate_states = states.map do |key, value|
          <<~HTML
            <li>
            <a class="dropdown-item#{" active" if pagestyle == key}" href="#page" data-viewmode="#{key}">#{value}</a>
            </li>
          HTML
        end
        <<~HTML
          <div class="layout-toggle">
            <div class="dropdown">
              <button class="btn btn-link dropdown-toggle" id="btn-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                #{states[pagestyle]}
              </button>
              <ul id="viewmode-actions" class="dropdown-menu">
                #{alternate_states.join "\n"}
              </ul>
            </div>
          </div>
        HTML
      end

      def self.chapheader(chapheading, chapsubheading)
        chapheading_suffix = ": " if chapheading
        <<~HTML
          <div class="breadcrumb">
            <a href="#page" class="link-offset-2 link-underline-opacity-50 link-underline-opacity-100-hover">
              #{chapheading}#{chapheading_suffix}#{chapsubheading}
            </a>
          </div>
        HTML
      end

      def self.chapheading(text)
        %(<h1 class="chapheading">#{text}</h1>) if text
      end

      # opts:
      # - chapheading: String
      # - chapsubheading: String
      # - content: String
      # - has_subnav: Boolean
      # - authors: String
      # - date: Date
      # - pagestyle: Symbol
      def self.main(opts)
        <<~HTML
          <main id="main" class="main fadein">
          <div id="content-container" class="content-container dynamic-width"  tabindex="0">
          #{chapheader opts[:chapheading], opts[:chapsubheading]}
          <div class="chaphead flip d-block">
            #{toggle_button opts[:pagestyle] if opts[:has_subnav]}
            #{chapheading opts[:chapheading]}
            <h1 class="chaptitle">#{opts[:chapsubheading]}</h1>
            <p class="lead chapauthors#{%( d-block) if opts[:pagestyle] == :presentation}">#{opts[:authors]}</p>
          </div>
          #{opts[:content]}
          </div>
          </main>
        HTML
      end

      def self.sitemap(entries)
        <<~XML
          <?xml version="1.0" encoding="UTF-8"?>
          <urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">

          #{entries.join "\n"}
          </urlset>
        XML
      end

      def self.sitemap_entry(url)
        <<~XML
          <url>
            <loc>#{url}</loc>
          </url>
        XML
      end

      def self.header(title, short_title, chapheading, has_subnav)
        sublink = <<~HTML
          <span id="header-chapheading" class="home-sublink"><a class="home" href="#page">#{chapheading}</a></span>
        HTML
        <<~HTML
          <header class="header#{" with-margin" unless has_subnav}">
            <div class="dynamic-width">
              <div class="home-container">
                <a class="home d-none d-sm-block" href="./">#{title}</a>
                <a class="home d-block d-sm-none" href="./">#{short_title}</a>
                #{sublink if chapheading}
              </div>
            </div>
          </header>
        HTML
      end

      def self.footer(authors)
        <<~HTML
          <footer class="footer fadein">
            <div class="footer-content dynamic-width">
              <div class="footer-left">&#169; <span id="cr-year"></span> #{authors}</div>
              <div class="footer-right">Built with
                <a href="https://github.com/ravirajani/asciidoctor-html">asciidoctor-html</a>
              </div>
            </div>
          </footer>
        HTML
      end

      def self.highlightjs(opts)
        return "" unless opts[:langs]

        html = [
          <<~HTML
            <link rel="stylesheet" href="#{Highlightjs::CDN_PATH}/styles/tomorrow-night-blue.min.css">
            <script defer src="#{Highlightjs::CDN_PATH}/highlight.min.js"></script>
          HTML
        ]
        opts[:langs].each do |lang|
          html << %(<script defer src="#{Highlightjs::CDN_PATH}/languages/#{lang}.min.js"></script>)
        end
        html << %(<script defer src="#{Highlightjs::LN_PLUGIN_PATH}"></script>) if opts[:linenumbering]
        html.join "\n"
      end

      def self.head(opts)
        <<~HTML
          <meta charset="utf-8">
          <meta name="viewport" content="width=device-width, initial-scale=1">
          #{%(<meta name="description" content="#{opts[:description]}">) if opts[:description]}
          #{%(<meta name="author" content="#{opts[:authors]}">) if opts[:authors]}
          <title>#{opts[:title]}</title>
          <link rel="icon" type="image/png" href="#{FAVICON_PATH}/favicon-96x96.png" sizes="96x96">
          <link rel="icon" type="image/svg+xml" href="#{FAVICON_PATH}/favicon.svg">
          <link rel="shortcut icon" href="#{FAVICON_PATH}/favicon.ico">
          <link rel="apple-touch-icon" sizes="180x180" href="#{FAVICON_PATH}/apple-touch-icon.png">
          <meta name="apple-mobile-web-app-title" content="#{opts[:short_title]}">
          <link rel="manifest" href="site.webmanifest">
          <script>
            (function() {
              const params = new URLSearchParams(window.location.search);
              const role = params.get('role');
              if (role && /^[a-zA-Z0-9_-]+$/.test(role)) {
                document.documentElement.classList.add(role);
              }
            })();
          </script>
          <link rel="stylesheet" href="#{CSS_PATH}/styles.css">
          #{highlightjs(opts)}
          <script>
            MathJax = {
              options: {
                enableMenu: false
              },
              startup: {
                typeset: false,
                pageReady() {
                  sidebar = document.getElementById('sidebar');
                  return sidebar && MathJax.typesetPromise([sidebar]);
                }
              },
              tex: {
                inlineMath: {'[+]': [['$', '$']]}
              },
              output: {
                displayOverflow: 'linebreak',
                linebreaks: {
                  lineleading: 0.5
                }
              }
            };
            ADHT = {}; // Custom namespace.
          </script>
          <script defer src="https://cdn.jsdelivr.net/npm/mathjax@4/tex-chtml.js"></script>
          <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"
                integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO"
                crossorigin="anonymous"></script>
        HTML
      end

      # opts:
      # - has_subnav: Boolean
      # - has_live: Boolean
      # - title: String
      # - short_title: String
      # - authors: String
      # - description: String
      # - chapheading: String
      # - chapsubheading: String
      # - langs: Array[String]
      # - at_head_end: String
      # - at_body_end: String
      # - paginator: String
      # - pagestyle: Symbol(single|multi|presentation)
      def self.html(content, nav_items, opts = {})
        nav = !nav_items.empty? && (nav_items.size > 1 || opts[:has_subnav])
        page_classes = ["page"]
        if opts[:has_subnav]
          page_classes << "multi" unless opts[:pagestyle] == :single
          page_classes << "presentation" if opts[:pagestyle] == :presentation
        end
        page_classname = page_classes.join " "
        <<~HTML
          <!DOCTYPE html>
          <html lang="en">
          <head>
          #{head(opts)}
          #{opts[:at_head_end]}
          </head>
          <body>
          #{sidebar(nav_items) if nav}
          <div id="page" class="#{page_classname}">
          <div class="loading-overlay">
            #{header opts[:title], opts[:short_title], opts[:chapheading], opts[:has_subnav]}
            <div class="spinner-container">
              <div class="spinner-border" role="status">
                <span class="visually-hidden">Loading...</span>
              </div>
            </div>
          </div>
          #{MENU_BTN if nav}
          #{header opts[:title], opts[:short_title], opts[:chapheading], opts[:has_subnav]}
          #{main content:, **opts}
          #{opts[:paginator]}
          #{footer opts[:authors]}
          </div> <!-- .page -->
          <script>document.getElementById("cr-year").textContent = (new Date()).getFullYear();</script>
          <script type="module">
          #{Highlightjs::PLUGIN if opts[:langs]}
          #{Popovers::POPOVERS}
          #{Sidebar::TOGGLE if nav}
          #{Flip::FLIP}
          #{Live::LIVE if nav && opts[:has_live]}
          </script>
          #{opts[:at_body_end]}
          </body>
          </html>
        HTML
      end
    end
  end
end
