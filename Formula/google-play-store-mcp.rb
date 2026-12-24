class GooglePlayStoreMcp < Formula
  desc "MCP server for the Google Play Developer API"
  homepage "https://github.com/ShipItSwifty/google-play-store-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/google-play-store-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.5.2/google-play-store-mcp-0.5.2-macos-universal.tar.gz"
      sha256 "1cfd7e9a3d2b7f6e1c73ea0efe69f951f89f4ea6ac64a261eb21d7f5ab42150d"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.5.2/google-play-store-mcp-0.5.2-linux-x86_64.tar.gz"
      sha256 "bb26869f27a2eb8eeb4d1dbf15cbb690d5b10087facea823087fb7d42a4e99da"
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
