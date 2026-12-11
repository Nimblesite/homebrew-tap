# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.6"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.6/osprey-native-0.10.6-darwin-arm64.tar.gz"
      sha256 "032763b690d536081ab79ec27219dea9035951c2fb7cd477082fec9410b527e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.6/osprey-native-0.10.6-linux-x64.tar.gz"
      sha256 "15cf7f09e8aa897afad1c66aaf33b1d23dc4c92b392af3c8e8ea7879ea921ecb"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.6", shell_output("#{bin}/osprey-native --version")
  end
end
