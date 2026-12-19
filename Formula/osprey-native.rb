# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.13.1"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.13.1/osprey-native-0.13.1-darwin-arm64.tar.gz"
      sha256 "e9d222d774d000c8332a29d8d8bb855de21bfee97fae1deb21080b965c2351e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.13.1/osprey-native-0.13.1-linux-x64.tar.gz"
      sha256 "a577dc889498c0090feb8c0406ca6a9639aefe2b75132104f9979bfb0f8c6b6d"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.13.1", shell_output("#{bin}/osprey-native --version")
  end
end
