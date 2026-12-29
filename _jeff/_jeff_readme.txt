export SDKROOT=$(xcrun --show-sdk-path)
mkdir -p lib/docs/filters/pydantic
# add files for filters and scraper

gem install bundler
bundle install

# did have to do this when bundle install failed failed then re-run bundle install:
# bundle config build.eventmachine "--with-cflags=-Wno-error=implicit-function-declaration -Wno-error=nullability-completeness"

# if change Gemfile, may need to do this:
# bundle update

bundle exec thor docs:list
bundle exec thor docs:list      # List available documentations
bundle exec thor docs:download  # Download one or more documentations
bundle exec thor docs:manifest  # Create the manifest file used by the app
bundle exec thor docs:generate  # Generate/scrape a documentation
bundle exec thor docs:page      # Generate/scrape a documentation page
bundle exec thor docs:package   # Package a documentation for use with docs:download
bundle exec thor docs:clean     # Delete documentation packages

# regenerate and force updating, since if public/docs/<doc_name> exists won't update
bundle exec thor docs:generate <doc_name> --force --fresh

# NOTE FOR many commented items, run _jeff/markdowns to get md files
# bundle exec thor docs:generate bun
# bundle exec thor docs:generate daily --verbose
# bundle exec thor docs:generate Docker
bundle exec thor docs:generate elisp
bundle exec thor docs:generate fastapi --verbose
bundle exec thor docs:generate go
bundle exec thor docs:generate gpui
bundle exec thor docs:generate javascript
# bundle exec thor docs:generate node
# bundle exec thor docs:generate pydantic --verbose
bundle exec thor docs:generate python
bundle exec thor docs:generate rust
bundle exec thor docs:generate sqlalchemy --verbose
# bundle exec thor docs:generate svelte
# bundle exec thor docs:generate sveltekit --verbose
bundle exec thor docs:generate tailwindcss
bundle exec thor docs:generate typescript

## Not intel macos
#bundle exec thor docs:generate hammerspoon2

# to view files:
bundle exec rackup -p 9292
# and connect to http://localhost:9292

cp -R public/dist/docs/pydantic /Users/jeffrey/.pi/agent/.local/share/devdocs/docsets/
cp -R public/dist/docs/sqlalchemy /Users/jeffrey/.pi/agent/.local/share/devdocs/docsets/
cp -R public/dist/docs/fastapi /Users/jeffrey/.pi/agent/.local/share/devdocs/docsets/
cp -R public/dist/docs/sveltekit /Users/jeffrey/.pi/agent/.local/share/devdocs/docsets/
cp -R public/dist/docs/daily /Users/jeffrey/.pi/agent/.local/share/devdocs/docsets/
cp public/docs/docs.json /Users/jeffrey/.pi/agent/.local/share/devdocs/docs.json.extras
