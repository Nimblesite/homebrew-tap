# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.7.1"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.7.1/osprey-native-0.7.1-darwin-arm64.tar.gz"
      sha256 "d4c36f9b3bad4591b28bd2239de2fe0691807fef4ed91a9a92cb57b78427a5f3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.7.1/osprey-native-0.7.1-linux-x64.tar.gz"
      sha256 "e73a302d0993e2e506758624fade040ff6124d48e4d598af4b8677599767d53e"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.7.1", shell_output("#{bin}/osprey-native --version")
  end
end
