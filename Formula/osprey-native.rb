# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.5.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.5.0/osprey-native-0.5.0-darwin-arm64.tar.gz"
      sha256 "01eef1640ceb0a63d4bdee56319168d84b527cc69d34355c250ec30464d7e8af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.5.0/osprey-native-0.5.0-linux-x64.tar.gz"
      sha256 "412a037c65c6e9944e6cf0070fed6c54cf7a4dd7c69ea9c9d8135e5c985993b7"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.5.0", shell_output("#{bin}/osprey-native --version")
  end
end
