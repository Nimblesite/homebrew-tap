# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.11.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.11.0/osprey-native-0.11.0-darwin-arm64.tar.gz"
      sha256 "16f326b1bf1b7400b3b9b82d2533bf3239411a640529e8107b18cf32dcd1840f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.11.0/osprey-native-0.11.0-linux-x64.tar.gz"
      sha256 "9c717705066594f83f8077902164426e0737fabd35d7d439c45df7b0a5d1ace7"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.11.0", shell_output("#{bin}/osprey-native --version")
  end
end
