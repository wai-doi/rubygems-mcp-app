require "mcp"
require_relative "lib/search_view"
require_relative "lib/search_gems_tool"

server = MCP::Server.new(
  name: "rubygems_mcp_app",
  version: "0.1.0",
  tools: [SearchGemsTool],
  resources: [SearchView],
)

MCP::Server::Transports::StdioTransport.new(server).open
