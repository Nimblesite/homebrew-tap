# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.10.13"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.13/osprey-native-0.10.13-darwin-arm64.tar.gz"
      sha256 "8aa9450045c8e390cef8ec72d3cbdc3bb4ff9c56208801af2e72738801cbb848"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.10.13/osprey-native-0.10.13-linux-x64.tar.gz"
      sha256 "783acb893059ee6678df5e330b77d8fef2d139a7509fc1add5a4a50499802489"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.10.13", shell_output("#{bin}/osprey-native --version")
  end
end
