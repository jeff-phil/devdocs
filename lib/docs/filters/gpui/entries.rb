module Docs
  class Gpui
    class EntriesFilter < Docs::EntriesFilter
      TYPE_BY_PREFIX = {
        'struct.' => 'Structs',
        'enum.' => 'Enums',
        'trait.' => 'Traits',
        'fn.' => 'Functions',
        'macro.' => 'Macros',
        'type.' => 'Type Aliases',
        'constant.' => 'Constants',
        'attr.' => 'Attribute Macros',
        'derive.' => 'Derive Macros'
      }.freeze

      def get_name
        return 'gpui' if root_page?

        heading = at_css('h1.fqn .in-band, .main-heading h1')
        return slug unless heading

        # Strip "Struct ", "Trait ", etc. and "Copy item path" button text
        text = heading.dup
        text.css('button, .out-of-band').remove
        text.content.strip.sub(/\A(Struct|Enum|Trait|Function|Macro|Type Alias|Constant|Module|Attribute Macro|Derive Macro)\s+/, '')
      end

      def get_type
        return 'Crate' if root_page?

        filename = File.basename(subpath)
        TYPE_BY_PREFIX.each do |prefix, type_name|
          return type_name if filename.start_with?(prefix)
        end

        return 'Modules' if filename == 'index.html' || subpath.end_with?('/')
        'Crate'
      end

      def additional_entries
        return [] if root_page? || get_type == 'Modules'

        css('section.method[id], section.variant[id], span.structfield[id]').each_with_object([]) do |node, entries|
          id = node['id']
          next if id.blank? || id.start_with?('impl-', 'synthetic-')

          code = node.at_css('h4.code-header, .code-header')
          next unless code

          member = code.content[/\b(?:fn|const|type)\s+([a-zA-Z0-9_]+)/, 1] ||
                   id.sub(/\A(?:method|variant|structfield|associatedtype|associatedconstant)\./, '')
          next if member.blank?

          entries << ["#{name}::#{member}", id]
        end
      end
    end
  end
end

