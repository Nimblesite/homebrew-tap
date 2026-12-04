class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.50.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.50.0/deslop-0.50.0-macos-arm64.tar.gz"
      sha256 "1a7ee179d0f9328072227cfa5858f34824405d34d6ee168656c7852feb019418"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.50.0/deslop-0.50.0-macos-x64.tar.gz"
      sha256 "60790d7673f395481170bdda36f0f6779d7726c04baadeb6e26844bc40452260"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.50.0/deslop-0.50.0-linux-arm64.tar.gz"
      sha256 "129f10ffdd8fb4733d20cb3218728157da3f61ead8b1f27c0fea2095d090fcba"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.50.0/deslop-0.50.0-linux-x64.tar.gz"
      sha256 "5dcc4b6a0ec151aec413192398cb4092fcc8339df7aec37ac17c16036595a08b"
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
    assert_match "0.50.0", shell_output("#{bin}/deslop --version")
  end
end
