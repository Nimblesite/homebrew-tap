class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.53.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.1/deslop-0.53.1-macos-arm64.tar.gz"
      sha256 "e2a694c005b216e2688ee9a80e6889e42ec7f1168900f2ab7952869ca22e6236"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.1/deslop-0.53.1-macos-x64.tar.gz"
      sha256 "eaa2bd6dc81cceb3444b016803da433c485e761defcf01443bae276c93a3dbfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.1/deslop-0.53.1-linux-arm64.tar.gz"
      sha256 "7971bfca58e37fb2f237d5df6df0d66eca23062b3f4a635d777f6214d65a29c4"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.1/deslop-0.53.1-linux-x64.tar.gz"
      sha256 "3b62c9b7f97072c84a76f3121fc682d5c9ebf7d0a2a63feec8e8cf799de68b30"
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
    assert_match "0.53.1", shell_output("#{bin}/deslop --version")
  end
end
