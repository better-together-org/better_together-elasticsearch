# frozen_string_literal: true

require_relative 'lib/better_together/elasticsearch/version'

Gem::Specification.new do |spec|
  spec.name = 'better_together-elasticsearch'
  spec.version = BetterTogether::Elasticsearch::VERSION
  spec.authors = ['Robert JJ Smith']
  spec.email = ['rob@bettertogethersolutions.com']
  spec.summary = 'Optional Elasticsearch extension for Better Together Community Engine'
  spec.description = 'Provides Elasticsearch client boot, indexing jobs, and search adapter wiring for Better Together.'
  spec.license = 'LGPL-3.0-or-later'
  spec.required_ruby_version = '>= 3.3' # rubocop:todo Gemspec/RequiredRubyVersion
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir['{app,lib}/**/*', '*.gemspec', 'README.md']
  spec.require_paths = ['lib']

  spec.add_dependency 'better_together', '>= 0.11.0'
  spec.add_dependency 'elasticsearch-model', '~> 8'
  spec.add_dependency 'elasticsearch-rails', '~> 8'
end
