# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.9.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.9.0/osprey-native-0.9.0-darwin-arm64.tar.gz"
      sha256 "65dcfc58df25da4a72a45c6a3bb0bad877c31a878e4407a163c5a02ef04dcc6f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.9.0/osprey-native-0.9.0-linux-x64.tar.gz"
      sha256 "cbe0aad9071806ebac2be827c0e0b4b7d9435d13da72ba0ca5120c54bc1457bd"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.9.0", shell_output("#{bin}/osprey-native --version")
  end
end
