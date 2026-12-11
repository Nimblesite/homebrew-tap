# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.4"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.4/osprey-native-0.10.4-darwin-arm64.tar.gz"
      sha256 "a78138681d301f658fd9f5d8083bc1e04fc121582f3fa324e06c22281314fd75"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.4/osprey-native-0.10.4-linux-x64.tar.gz"
      sha256 "7deab986e63d15f395ccb7111b83fa639d2b3c89745d7f4462c3f82c950279fe"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.4", shell_output("#{bin}/osprey-native --version")
  end
end
