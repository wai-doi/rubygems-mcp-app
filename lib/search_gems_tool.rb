require "json"
require "net/http"

class SearchGemsTool < MCP::Tool
  tool_name "search_gems"
  description "Search gems on RubyGems.org by keyword"
  input_schema(
    properties: {
      query: { type: "string", description: "Search keyword" },
    },
    required: ["query"],
  )
  annotations(read_only_hint: true, destructive_hint: false)
  meta(ui: { resourceUri: SearchView.uri })

  class << self
    def call(query:)
      gems = search(query).map { |gem| gem.slice("name", "info", "version", "downloads", "project_uri") }
      MCP::Tool::Response.new([{ type: "text", text: gems.to_json }], structured_content: { gems: gems })
    end

    private

    def search(query)
      uri = URI("https://rubygems.org/api/v1/search.json")
      uri.query = URI.encode_www_form(query: query)
      JSON.parse(Net::HTTP.get(uri))
    end
  end
end
