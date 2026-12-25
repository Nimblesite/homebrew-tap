# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.15.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.15.0/osprey-native-0.15.0-darwin-arm64.tar.gz"
      sha256 "7d134cb826e1afde54e23e966daa742d1969772cc93e7ed58d4b7502c67c89f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.15.0/osprey-native-0.15.0-linux-x64.tar.gz"
      sha256 "365b0f0d802d5d9e2059951b19872c5e2841ad04821625826d5a5143093c77f5"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.15.0", shell_output("#{bin}/osprey-native --version")
  end
end
