class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.51.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.51.0/deslop-0.51.0-macos-arm64.tar.gz"
      sha256 "17f65e3309c27d4a5f130e4be581a8b72abde1e9ea36efbed5f2e0962a0ae132"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.51.0/deslop-0.51.0-macos-x64.tar.gz"
      sha256 "9aad3c5b15cae101d9acd7bbc81dff02a8c7b9bd4aebba1a2df51d4b9f584a71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.51.0/deslop-0.51.0-linux-arm64.tar.gz"
      sha256 "5fb058fa518214ea4c3ac93aeee4c653d6b7933147a0ebbe8a82caa1e4fd18f9"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.51.0/deslop-0.51.0-linux-x64.tar.gz"
      sha256 "88a0dfd7d8bab1d79026d599d5d33d028d90dd5f1a9c8085a34e955b8359ce4f"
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
    assert_match "0.51.0", shell_output("#{bin}/deslop --version")
  end
end
