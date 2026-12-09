# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.8.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.8.0/osprey-native-0.8.0-darwin-arm64.tar.gz"
      sha256 "258b825f9d7428b8b5f23f8db8af18a438704fd1d32838fcd4935ab9b622e2eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.8.0/osprey-native-0.8.0-linux-x64.tar.gz"
      sha256 "3fb8cec0733a64e84563e570908c8a91e796088ad69bf094210253a99db658cb"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.8.0", shell_output("#{bin}/osprey-native --version")
  end
end
