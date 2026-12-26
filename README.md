# Better Together Elasticsearch

Optional Elasticsearch integration for Community Engine.

This gem owns all Elasticsearch-specific behavior:

- Elasticsearch client configuration
- Community Engine model integration
- indexing callbacks and background jobs
- Elasticsearch search adapter wiring

`better_together` core stays Elasticsearch-free. It only exposes the generic search backend registry and searchable-model registry used by all backends.

## Community Engine models

The gem auto-registers document concerns for the built-in Better Together models during boot.

## Host app extension pattern

Host apps should define their own Elasticsearch document concern and register it with the gem.

```ruby
# config/initializers/better_together_elasticsearch.rb
BetterTogether::Elasticsearch.register_model_document(
  model_name: 'MyApp::Article',
  concern_name: 'MyApp::ArticleElasticsearchDocument'
)
```

```ruby
# app/models/concerns/my_app/article_elasticsearch_document.rb
module MyApp
  module ArticleElasticsearchDocument
    extend ActiveSupport::Concern
    include BetterTogether::Elasticsearch::Document

    included do
      settings index: default_elasticsearch_index
    end

    def as_indexed_json(_options = {})
      {
        id:,
        title:,
        body:
      }.compact.as_json
    end
  end
end
```

The concern is included into the host model during `to_prepare`, so it can safely live in the app and reload in development.

## Running the specs

The specs boot Community Engine's dummy app at the commit pinned by `CE_REF` in the `Gemfile`:

```bash
bin/dc build test
bin/dc-setup                        # create the test database (once)
bin/dc-run bundle exec rspec spec
```
