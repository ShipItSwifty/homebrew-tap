class GooglePlayStoreMcp < Formula
  desc "MCP server for the Google Play Developer API"
  homepage "https://github.com/ShipItSwifty/google-play-store-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/google-play-store-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.4.0/google-play-store-mcp-0.4.0-macos-universal.tar.gz"
      sha256 "498b642045c02b980aad37c8cd37f8a891eb1756051c3d329c4595ca65c4eef7"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.4.0/google-play-store-mcp-0.4.0-linux-x86_64.tar.gz"
      sha256 "0b735fd2e2e3728e012fb81453940eefcba678acde6cb29db64c0e3e9e4ac8cf"
    end
  end

  on_macos do
    depends_on macos: :tahoe
  end

  def install
    bin.install "google-play-store-mcp"
  end

  test do
    assert_match(/\A\d+\.\d+\.\d+/, shell_output("#{bin}/google-play-store-mcp --version"))
    assert_match "USAGE:", shell_output("#{bin}/google-play-store-mcp --help")
  end
end
