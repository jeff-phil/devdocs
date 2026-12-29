module Docs
  class Gpui < UrlScraper
    self.name = 'GPUI'
    self.slug = 'gpui'
    self.type = 'rust'
    self.release = '0.3.0'
    self.base_url = File.join('https://docs.rs', 'gpui', 'latest', 'gpui') + '/'
    self.root_path = 'index.html'

    html_filters.push 'gpui/clean_html', 'gpui/entries', 'rust/clean_html'

    options[:rate_limit] = 60

    options[:skip_patterns] = [
      /\Asrc\//,
      /implementors\//,
      /\.\.\//,
      /\Aall\.html\z/,
      /\Asettings\.html\z/,
      /\Ahelp\.html\z/
    ]

    options[:attribution] = <<-HTML
      &copy; Zed Industries, Inc.<br>
      Licensed under the Apache License, Version 2.0.
    HTML
  end
end

