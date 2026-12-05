class SearchView < MCP::Resource
  uri "ui://rubygems-mcp-app/search-v1.html"
  mime_type MCP::Apps::RESOURCE_MIME_TYPE

  def self.contents
    MCP::Resource::TextContents.new(
      uri: uri,
      mime_type: mime_type,
      # MCP clients may start the server without LANG, which makes Ruby read files as US-ASCII.
      text: File.read(File.expand_path("search_view.html", __dir__), encoding: "UTF-8"),
      meta: { ui: { csp: { resourceDomains: ["https://unpkg.com"] } } },
    )
  end
end
