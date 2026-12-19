# typed: false
# frozen_string_literal: true
class OspreyNative < Formula
  desc "Build native apps for any device: starts an Osprey Native project, fetches its host and runs it"
  homepage "https://nimblesite.github.io/osprey-native/"
  version "0.13.0"
  depends_on "nimblesite/tap/osprey"
  depends_on "nimblesite/tap/osprey-pkg"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.13.0/osprey-native-0.13.0-darwin-arm64.tar.gz"
      sha256 "7a7b182f3b313df99dfe4bd2e80c996c30f5b6e353caa6fd23118e94ccbc113b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-native/releases/download/v0.13.0/osprey-native-0.13.0-linux-x64.tar.gz"
      sha256 "b006418bbb21fe7124e98860d5297fcb158fcd994d80480588e3291fa77eed70"
    end
  end

  def install
    bin.install "osprey-native"
  end

  test do
    assert_match "osprey-native 0.13.0", shell_output("#{bin}/osprey-native --version")
  end
end
