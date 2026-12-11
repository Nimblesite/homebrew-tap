# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.5"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.5/osprey-native-0.10.5-darwin-arm64.tar.gz"
      sha256 "a1fd625edc1da44cba942966a2b009dc3ea41cf517bde4ec17010dcb0ba32c54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.5/osprey-native-0.10.5-linux-x64.tar.gz"
      sha256 "b48e6c32082d7be8b5ae65f185fe6eb2028ee7d106542100d7b1a0e053e06585"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.5", shell_output("#{bin}/osprey-native --version")
  end
end
