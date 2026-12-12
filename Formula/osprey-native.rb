# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.9"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.9/osprey-native-0.10.9-darwin-arm64.tar.gz"
      sha256 "6658bdde02a029f5cb8b0bbb7cfeae2281f112b423a63891405437e9c38d46c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.9/osprey-native-0.10.9-linux-x64.tar.gz"
      sha256 "e214cf6d58fd56ff640d92f82f3f64f7b7aa3cffbfd3a98396a895672bc10542"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.9", shell_output("#{bin}/osprey-native --version")
  end
end
