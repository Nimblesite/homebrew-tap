# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.7.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.7.0/osprey-native-0.7.0-darwin-arm64.tar.gz"
      sha256 "7c270b58e956fbd9be0b102a3e1f61af22061203fed4eabfdd7d120b30378209"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.7.0/osprey-native-0.7.0-linux-x64.tar.gz"
      sha256 "3546accb90f6c51d966d6abb888af58dd48557433f7033228d6f2142cfb44831"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.7.0", shell_output("#{bin}/osprey-native --version")
  end
end
