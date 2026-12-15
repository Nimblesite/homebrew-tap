class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.53.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.0/deslop-0.53.0-macos-arm64.tar.gz"
      sha256 "d5bc6575fbe20d7aacd0a5460d75bdc79187a83e8c7fba09a9460aee492b0939"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.0/deslop-0.53.0-macos-x64.tar.gz"
      sha256 "d11b516119a38caf5b3d730ced0a3a482ed74f1daf3afe83a0ff6973cd349303"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.0/deslop-0.53.0-linux-arm64.tar.gz"
      sha256 "759f589b4ee4ebc786b7a5b35e7008691d12c5fba52f7a41aaab767364c28b60"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.0/deslop-0.53.0-linux-x64.tar.gz"
      sha256 "0770383e9d81d5d3cd4939f1f975b3e00ba1f4647c603248c085369e8e0e7496"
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
    assert_match "0.53.0", shell_output("#{bin}/deslop --version")
  end
end
