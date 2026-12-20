# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.14.1"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.14.1/osprey-native-0.14.1-darwin-arm64.tar.gz"
      sha256 "f89651324246111982f43bb7f7aba44b6bfdad4e6668141e931494c640c5a374"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.14.1/osprey-native-0.14.1-linux-x64.tar.gz"
      sha256 "befb52757e540162a4549904013ab883924fb2b817d7644c0b91c440b6d8e7be"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.14.1", shell_output("#{bin}/osprey-native --version")
  end
end
