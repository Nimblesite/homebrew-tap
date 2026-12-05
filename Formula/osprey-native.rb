# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.2.2"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.2.2/osprey-native-0.2.2-darwin-arm64.tar.gz"
      sha256 "e84cd801f4e208ac8a9d8777720de59c5afcf3ff5e0f69ee2a372e3f26726900"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.2.2/osprey-native-0.2.2-linux-x64.tar.gz"
      sha256 "9ff465441789e5c3c3fc8b79c3224abcb28fb69c2acfe620139299994f433327"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.2.2", shell_output("#{bin}/osprey-native --version")
  end
end
