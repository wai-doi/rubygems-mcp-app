require "mcp"
require_relative "lib/search_view"
require_relative "lib/search_gems_tool"
require_relative "lib/gem_versions_tool"

server = MCP::Server.new(
  name: "rubygems_mcp_app",
  version: "0.1.0",
  tools: [SearchGemsTool, GemVersionsTool],
  resources: [SearchView],
)

MCP::Server::Transports::StdioTransport.new(server).open
