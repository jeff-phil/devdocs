module Docs
  class Hammerspoon2
    class CleanHtmlFilter < Docs::Filter
      def call
        @doc = at_css('.col-content') || @doc

        css('.tsd-navigation', '.tsd-page-toolbar', '.tsd-breadcrumb', 'footer').remove
        css('a.tsd-anchor-icon').remove

        doc
      end
    end
  end
end
