class AppStoreConnectMcp < Formula
  desc "MCP server for the App Store Connect and Xcode Cloud read API"
  homepage "https://github.com/ShipItSwifty/app-store-connect-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/app-store-connect-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.6.0/app-store-connect-mcp-0.6.0-macos-universal.tar.gz"
      sha256 "235b84c401be391b61171d55e12dbb09beab938a3ca414e979de4984e1153d26"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/app-store-connect-mcp/releases/download/0.6.0/app-store-connect-mcp-0.6.0-linux-x86_64.tar.gz"
      sha256 "4d061658c498e42f2e467e144c1839eba64e79810a1402fd5554014e5e792930"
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
