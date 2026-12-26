class Shipit < Formula
  desc "Swift-native CLI toolkit for iOS and Android release automation"
  homepage "https://github.com/shipitswifty/shipitswifty"
  license "MIT"

  head "https://github.com/ShipItSwifty/shipitswifty.git", branch: "main"

  stable do
    on_macos do
      url "https://github.com/ShipItSwifty/shipitswifty/releases/download/0.8.1/shipit-0.8.1-macos-universal.tar.gz"
      sha256 "093cfdb8457f4251968db0ad552f8c95a5fc55e9e61d853a66e46242fc83ff2b"
    end

    on_linux do
      url "https://github.com/ShipItSwifty/shipitswifty/releases/download/0.8.1/shipit-0.8.1-linux-static.tar.gz"
      sha256 "8464395f665696fed4b54ed214e5f81b4b3600ad6158c98c190908617bc53ae8"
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
