# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.14.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.14.0/osprey-native-0.14.0-darwin-arm64.tar.gz"
      sha256 "fa9fe6a199bb0026b345bc4a97c7cbf5fbe0ae0223dc40f3a1746ed02d06f2d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.14.0/osprey-native-0.14.0-linux-x64.tar.gz"
      sha256 "6f0291f5f41652564e1961757351d8301a1d0756006fb5729ea5012714a13ce0"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.14.0", shell_output("#{bin}/osprey-native --version")
  end
end
