# frozen_string_literal: true

source "https://rubygems.org"

# Specify your gem's dependencies in frontgo.gemspec
gemspec

group :development do
  gem "irb"
  gem "standard", "~> 1.3"
end

group :development, :test do
  gem "rake", "~> 13.0"
end

group :test do
  gem "minitest", "~> 5.16"
  gem "vcr"
  gem "webmock"

  # cgi was removed from the Ruby standard library in 4.0; VCR still depends on it.
  gem "cgi"
end
