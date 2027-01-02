# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.16.2"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.16.2/osprey-native-0.16.2-darwin-arm64.tar.gz"
      sha256 "34cd58c08e932318f927d6a72fd636435a204a98aba047d108ac0a63d4c0c795"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.16.2/osprey-native-0.16.2-linux-x64.tar.gz"
      sha256 "cb4da71a9fcaf1f804ae89677e0ff57fb8b8f7e71c87a7f6d6af53ac431a7c5e"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.16.2", shell_output("#{bin}/osprey-native --version")
  end
end
