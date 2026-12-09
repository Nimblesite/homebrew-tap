class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.52.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.3/deslop-0.52.3-macos-arm64.tar.gz"
      sha256 "054299d9d3397363ce7e6517f9be940eae324f005c007b7cbbb69425ebf06a4a"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.3/deslop-0.52.3-macos-x64.tar.gz"
      sha256 "d021338dcf52bb5eaee314d7b1098ccd1a8e61b2fbc3959e676792d4d3d34201"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.3/deslop-0.52.3-linux-arm64.tar.gz"
      sha256 "5ffbae1f7724f4908f3b430818b395efd01c914e17b1dd0494fb31fea5cd24c5"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.3/deslop-0.52.3-linux-x64.tar.gz"
      sha256 "e272b53bcc3843c627fd25b91791c1b9fae0cc0288f7ec0c1848be96c3a50a46"
    end
  end

  # Install all three binaries unconditionally. The release tarball
  # always contains them (the packaging step copies deslop, deslop-lsp,
  # and deslop-mcp, and verify-deployment-binaries.mjs gates the build
  # on their presence). A bare  fails loudly if a binary
  # is ever missing — a silent  guard previously let a
  # stale tarball install only , leaving deslop-mcp off PATH
  # (issue #240).
  def install
    bin.install "deslop"
    bin.install "deslop-lsp"
    bin.install "deslop-mcp"
  end

  test do
    assert_match "0.52.3", shell_output("#{bin}/deslop --version")
  end
end
