module Docs
  class Hammerspoon2 < UrlScraper
    self.name = 'Hammerspoon 2'
    self.slug = 'hammerspoon2'
    self.type = 'simple'
    self.release = '2.0.1'
    # Swap `/js/` for `/ts/` if you write your config in TypeScript
    self.base_url = 'https://www.hammerspoon.org/2/main/ts/'
    self.root_path = 'index.html'

    html_filters.push 'hammerspoon2/entries', 'hammerspoon2/clean_html'

    options[:attribution] = <<-HTML
      &copy; Hammerspoon Contributors<br>
      Licensed under the MIT License.
    HTML
  end
end
