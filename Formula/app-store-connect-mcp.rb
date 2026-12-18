class AppStoreConnectMcp < Formula
  desc "MCP server for the App Store Connect and Xcode Cloud read API"
  homepage "https://github.com/ShipItSwifty/app-store-connect-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/app-store-connect-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.4.0/app-store-connect-mcp-0.4.0-macos-universal.tar.gz"
      sha256 "582f82839da23ef5cfdafd5c4fa9a1eed02526999b55fc311f05b6cc195175e3"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.4.0/app-store-connect-mcp-0.4.0-linux-x86_64.tar.gz"
      sha256 "59a8980ab8d07961c2148daea1898be165fffa1a3feab93236ea0235b2b97e9d"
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
