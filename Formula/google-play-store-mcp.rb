class GooglePlayStoreMcp < Formula
  desc "MCP server for the Google Play Developer API"
  homepage "https://github.com/ShipItSwifty/google-play-store-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/google-play-store-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.3.0/google-play-store-mcp-0.3.0-macos-universal.tar.gz"
      sha256 "47014b3fcfb0ddca8d5e241e79bd9abf4b5990e19d7d06dfb6a5772752d41229"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.3.0/google-play-store-mcp-0.3.0-linux-x86_64.tar.gz"
      sha256 "4f569a13866fb09623104a5e380e99e4fd8dddb0c87243fee44c4d3a1b56fbc1"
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
