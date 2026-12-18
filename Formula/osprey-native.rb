# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.12.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.12.0/osprey-native-0.12.0-darwin-arm64.tar.gz"
      sha256 "4ba88153c7d61cfde96cc33a10d7b666c685b70adadd8ccef6ddfcde6d89a125"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.12.0/osprey-native-0.12.0-linux-x64.tar.gz"
      sha256 "ee442455e78875b1073f796611964c0836e16f9978788a6c748304a9c8285d74"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.12.0", shell_output("#{bin}/osprey-native --version")
  end
end
