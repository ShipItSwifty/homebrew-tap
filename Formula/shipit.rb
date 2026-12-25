class Shipit < Formula
  desc "Swift-native CLI toolkit for iOS and Android release automation"
  homepage "https://github.com/shipitswifty/shipitswifty"
  license "MIT"

  head "https://github.com/ShipItSwifty/shipitswifty.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/shipitswifty/releases/download/0.8.0/shipit-0.8.0-macos-universal.tar.gz"
      sha256 "5d3d0d88d379158ca087ee7043faca9d81a6b77e3a465b2336eb59c9abd1c88f"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/shipitswifty/releases/download/0.8.0/shipit-0.8.0-linux-static.tar.gz"
      sha256 "9ed66e45ae9b777b4370df6f4257a82ada5ef5f4a2e49e56f536ed15f5bbab12"
    end
  end

  def install
    bin.install "shipit"
  end

  test do
    assert_match "OVERVIEW: Swift-native CLI for iOS and Android app release automation.",
                 shell_output("#{bin}/shipit --help")
    assert_match(/\A\d+\.\d+\.\d+/, shell_output("#{bin}/shipit --version"))
  end
end
