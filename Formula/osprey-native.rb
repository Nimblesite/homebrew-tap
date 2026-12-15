# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.12"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.12/osprey-native-0.10.12-darwin-arm64.tar.gz"
      sha256 "94b17a1fab9110dec0710ede3e9a4d9492a4eea9e34f3ee67e5e8c5206368fb2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.12/osprey-native-0.10.12-linux-x64.tar.gz"
      sha256 "631af7fe7f5b1de99003301f6619c01b8e32769227e4c5445a11bd26523db17b"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.12", shell_output("#{bin}/osprey-native --version")
  end
end
