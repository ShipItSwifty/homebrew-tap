class AppStoreConnectMcp < Formula
  desc "MCP server for the App Store Connect and Xcode Cloud read API"
  homepage "https://github.com/ShipItSwifty/app-store-connect-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/app-store-connect-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.7.0/app-store-connect-mcp-0.7.0-macos-universal.tar.gz"
      sha256 "84178f2dd6ec275de0400226183c1117c991f8f08032a1a4bbe0d789835cc497"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.7.0/app-store-connect-mcp-0.7.0-linux-x86_64.tar.gz"
      sha256 "a4e91ac2c16b0805a17e5b03907e02b4d259d90dce08806d755aa1c74a6dc3a5"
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
