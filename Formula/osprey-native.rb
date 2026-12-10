# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.0/osprey-native-0.10.0-darwin-arm64.tar.gz"
      sha256 "4031dea01ca387c9695913ea253bc2e24e1357d8ead1de88b59b832dcb24447b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.0/osprey-native-0.10.0-linux-x64.tar.gz"
      sha256 "df255b3168d5120ebf818d58bab7978d63527a434c5d919649f91e3b245b317c"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.0", shell_output("#{bin}/osprey-native --version")
  end
end
