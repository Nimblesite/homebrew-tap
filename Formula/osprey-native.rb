# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.8"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.8/osprey-native-0.10.8-darwin-arm64.tar.gz"
      sha256 "e24627f32c35a83240a0fc6e907c4acf49512e29536eb02e16dafa0cfa6a0b04"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.8/osprey-native-0.10.8-linux-x64.tar.gz"
      sha256 "e797d4492f6a0dbc043b85df188dbc1db911e20b7539a400e9e20e5f0e373e28"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.8", shell_output("#{bin}/osprey-native --version")
  end
end
