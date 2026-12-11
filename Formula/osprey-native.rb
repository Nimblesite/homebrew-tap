# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.7"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.7/osprey-native-0.10.7-darwin-arm64.tar.gz"
      sha256 "84ca1c190631e8c542da7f502aaf999e7069ea7fed20943039863884da70c219"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.7/osprey-native-0.10.7-linux-x64.tar.gz"
      sha256 "9e3de21a421e10c3909cc21952199cc32d827fae06d72f0afc1cbfcd9c072e50"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.7", shell_output("#{bin}/osprey-native --version")
  end
end
