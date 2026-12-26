class AppStoreConnectMcp < Formula
  desc "MCP server for the App Store Connect and Xcode Cloud read API"
  homepage "https://github.com/ShipItSwifty/app-store-connect-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/app-store-connect-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.7.1/app-store-connect-mcp-0.7.1-macos-universal.tar.gz"
      sha256 "e28ab0a152242d877ee6b70efe77a7d345d427d963ae34a83ac4be4596dbc4fd"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.7.1/app-store-connect-mcp-0.7.1-linux-x86_64.tar.gz"
      sha256 "2de3c24431781f9643e55a9fb93eae349700d86aa42c743c0bf941a6127bf027"
    end
  end

  on_macos do
    depends_on macos: :tahoe
  end

  def install
    bin.install "app-store-connect-mcp"
  end

  test do
    assert_match(/\A\d+\.\d+\.\d+/, shell_output("#{bin}/app-store-connect-mcp --version"))
    assert_match "USAGE:", shell_output("#{bin}/app-store-connect-mcp --help")
  end
end
