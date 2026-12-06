# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.4.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.4.0/osprey-native-0.4.0-darwin-arm64.tar.gz"
      sha256 "f1d431d3735bc977127e9b9445483a7bd6dd40f7470175f79727e6735a06f271"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.4.0/osprey-native-0.4.0-linux-x64.tar.gz"
      sha256 "8f1a8e0f5547182279b21dc6827c45c93060f213aca6d07c7fcb2c119c2c0d40"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.4.0", shell_output("#{bin}/osprey-native --version")
  end
end
