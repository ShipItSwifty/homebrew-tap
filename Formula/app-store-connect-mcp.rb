class AppStoreConnectMcp < Formula
  desc "MCP server for the App Store Connect and Xcode Cloud read API"
  homepage "https://github.com/ShipItSwifty/app-store-connect-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/app-store-connect-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.5.1/app-store-connect-mcp-0.5.1-macos-universal.tar.gz"
      sha256 "e819aadbb72b8644c36068aa8fb6913993ebafda7c9fee0b5b9a43541429c93a"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.5.1/app-store-connect-mcp-0.5.1-linux-x86_64.tar.gz"
      sha256 "ebb63712dcd1e0b13a744307e61ca11917fa08645153a6927e9330f55cf878b6"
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
