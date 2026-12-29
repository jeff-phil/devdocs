module Docs
  class Hammerspoon2
    class EntriesFilter < Docs::EntriesFilter
      def get_name
        at_css('h1')&.content&.strip || slug
      end

      def get_type
        if slug.start_with?('modules/')
          'Modules'
        elsif slug.start_with?('classes/', 'interfaces/', 'types/')
          'Types'
        else
          'Guides'
        end
      end

      def additional_entries
        return [] if root_page?

        css('section.tsd-member').each_with_object([]) do |node, entries|
          heading = node.at_css('h3')
          next unless heading

          member_name = heading.content.strip
          id = node['id'] || heading['id']
          next unless id

          # Prefix with the module or type name (e.g. "hs.hotkey.bind")
          prefix = name.sub(/\s*\(.*\)$/, '').strip
          entries << ["#{prefix}.#{member_name}", id]
        end
      end
    end
  end
end

