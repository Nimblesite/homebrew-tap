# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.3.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.3.0/osprey-native-0.3.0-darwin-arm64.tar.gz"
      sha256 "50b3818a03f59a0d633afea0f91b7fe8a584ea0ce981111d6416555ac20c5f24"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.3.0/osprey-native-0.3.0-linux-x64.tar.gz"
      sha256 "f8db2d15fb893607930251f2209fde6cfd37b2f0be471f8752dbad221ea3df4f"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.3.0", shell_output("#{bin}/osprey-native --version")
  end
end
