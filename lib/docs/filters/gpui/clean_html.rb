module Docs
  class Gpui
    class CleanHtmlFilter < Docs::Filter
      def call
        css('.nav-container', 'rustdoc-topbar', 'rustdoc-toolbar').remove
        doc
      end
    end
  end
end

