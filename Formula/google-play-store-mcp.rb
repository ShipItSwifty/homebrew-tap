class GooglePlayStoreMcp < Formula
  desc "MCP server for the Google Play Developer API"
  homepage "https://github.com/ShipItSwifty/google-play-store-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/google-play-store-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.5.0/google-play-store-mcp-0.5.0-macos-universal.tar.gz"
      sha256 "0957165e85ecb7e008c579c222279638e49eec653f48d3f65aceef2d38fee580"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.5.0/google-play-store-mcp-0.5.0-linux-x86_64.tar.gz"
      sha256 "861717d01af67aff41095995d52c5d519e6e9e02c5a0c65c5f4525b731e21939"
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
