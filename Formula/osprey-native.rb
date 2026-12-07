# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.6.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.6.0/osprey-native-0.6.0-darwin-arm64.tar.gz"
      sha256 "b95afdab4f2fcc919538bc22891331069342716f7c7353c049fe1f400a9d14a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.6.0/osprey-native-0.6.0-linux-x64.tar.gz"
      sha256 "a94d2c6a45d612fd4fb9c731253201e40c3ab0c298295d31c7141ac22fd4b8ae"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.6.0", shell_output("#{bin}/osprey-native --version")
  end
end
