# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.3.1"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.3.1/osprey-native-0.3.1-darwin-arm64.tar.gz"
      sha256 "0f08e01e8590ec0d397fb355b352167d1c00dac9bd420db5eac71480f0fde808"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.3.1/osprey-native-0.3.1-linux-x64.tar.gz"
      sha256 "80eb166cbed340e54cf82903a55a5806907d1430534fb732f02fe726bd73727f"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.3.1", shell_output("#{bin}/osprey-native --version")
  end
end
