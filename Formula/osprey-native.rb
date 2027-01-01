# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.16.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.16.0/osprey-native-0.16.0-darwin-arm64.tar.gz"
      sha256 "86a7cf566397a6d1cf4fb4b3a2ccd4579bcc6f7a3d015e8660b77af2d4885a23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.16.0/osprey-native-0.16.0-linux-x64.tar.gz"
      sha256 "b8e86437de9f6d92013dd59efc4b25f4a0695eb32dab404351f27f6e802c1d32"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.16.0", shell_output("#{bin}/osprey-native --version")
  end
end
