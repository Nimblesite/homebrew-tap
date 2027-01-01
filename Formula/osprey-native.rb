# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.16.1"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.16.1/osprey-native-0.16.1-darwin-arm64.tar.gz"
      sha256 "a8d1d9f2e0c4a3feace1305ec41cd8aecc181c56d3630f1f5fee3329a5932631"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.16.1/osprey-native-0.16.1-linux-x64.tar.gz"
      sha256 "d87d285c0517b9a8fa3785cc694ffc05b83a8dbab1f3eef4f740aae73e518ae1"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.16.1", shell_output("#{bin}/osprey-native --version")
  end
end
