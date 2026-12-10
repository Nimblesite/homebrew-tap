# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.1"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.1/osprey-native-0.10.1-darwin-arm64.tar.gz"
      sha256 "eac0e604829b2764ba5b3f2c8cbfc1d030405d1f2130577b407f6478b7c2875a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.1/osprey-native-0.10.1-linux-x64.tar.gz"
      sha256 "459f951baface6da2852560d12038a91b40b2631bfda654835fa3b28eff13649"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.1", shell_output("#{bin}/osprey-native --version")
  end
end
