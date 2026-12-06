require "json"
require "net/http"

class GemVersionsTool < MCP::Tool
  tool_name "gem_versions"
  description "List the latest versions of a gem on RubyGems.org"
  input_schema(
    properties: {
      name: { type: "string", description: "Gem name" },
    },
    required: ["name"],
  )
  annotations(read_only_hint: true, destructive_hint: false)
  meta(ui: { visibility: ["app"] })

  class << self
    def call(name:)
      versions = fetch(name).first(10).map { |version| version.slice("number", "created_at", "prerelease") }
      MCP::Tool::Response.new([{ type: "text", text: versions.to_json }], structured_content: { versions: versions })
    end

    private

    def fetch(name)
      uri = URI("https://rubygems.org/api/v1/versions/#{URI.encode_www_form_component(name)}.json")
      JSON.parse(Net::HTTP.get(uri))
    end
  end
end
