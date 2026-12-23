class GooglePlayStoreMcp < Formula
  desc "MCP server for the Google Play Developer API"
  homepage "https://github.com/ShipItSwifty/google-play-store-mcp"
  license "MIT"

  head "https://github.com/ShipItSwifty/google-play-store-mcp.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.5.1/google-play-store-mcp-0.5.1-macos-universal.tar.gz"
      sha256 "8e86a3f7ed14560eb7402cf4b5ed7f2bf608b9b6e88b789b7c0666313c63da17"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/google-play-store-mcp/releases/download/0.5.1/google-play-store-mcp-0.5.1-linux-x86_64.tar.gz"
      sha256 "05fb2956670e36c13771f24af08b5754acce46511550713ddd15c17de4a888b9"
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
