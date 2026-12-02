# frozen_string_literal: true

require 'nokogiri'

module Jekyll
  module PageFeatures
    MATH_DELIMITER = /\\(?:\(|\[|(?:begin|ref|eqref)\{)|\$\$/.freeze

    def page_features(content)
      html = Nokogiri::HTML5.fragment(content.to_s)
      tables = html.css('table')

      {
        'math' => math_content?(html),
        'masonry' => !!html.at_css('.grid'),
        'zoom' => !!html.at_css('[data-zoomable]'),
        'tables' => !tables.empty?,
        'bootstrap_table' => tables.any? do |table|
          # Match the tables enhanced by no_defer.js, plus explicit opt-ins.
          table['data-toggle'] == 'table' || table.ancestors('[class*="news"], [class*="card"], code').empty?
        end,
        'highlight' => !!html.at_css('.highlight, .highlighter-rouge, pre code, d-code'),
        'copy_code' => !!html.at_css('pre code, pre pre:not(.lineno)')
      }
    end

    private

    def math_content?(html)
      return true if html.at_css('math, script[type^="math/tex"]')

      # Ignore delimiters in code samples, scripts and styles.
      html.xpath('.//text()[not(ancestor::pre or ancestor::code or ancestor::script or ancestor::style or ancestor::textarea or ancestor::noscript)]').any? do |node|
        node.text.match?(MATH_DELIMITER)
      end
    end
  end
end

Liquid::Template.register_filter(Jekyll::PageFeatures)
