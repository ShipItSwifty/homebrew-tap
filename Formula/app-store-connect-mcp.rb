class AppStoreConnectMcp < Formula
  desc "MCP server for the App Store Connect and Xcode Cloud read API"
  homepage "https://github.com/ShipItSwifty/app-store-connect-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/app-store-connect-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.5.0/app-store-connect-mcp-0.5.0-macos-universal.tar.gz"
      sha256 "ffe97d6efe6240442a88231bb67497fc03c8d2eb7badf3df06e3ee5816edf587"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.5.0/app-store-connect-mcp-0.5.0-linux-x86_64.tar.gz"
      sha256 "0bb28a771a0fcbc19cacba14c885b2a9e3080b477d2d9ee22a8390156e6c01bf"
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
