class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.48.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.48.0/deslop-0.48.0-macos-arm64.tar.gz"
      sha256 "982b8f3a64339b7413cc6a6bc4c4d45c2e425de0b1244e282fd7f73d7f12b60d"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.48.0/deslop-0.48.0-macos-x64.tar.gz"
      sha256 "98ff219667278066f97e0a9923a945e8d5f513e1436b3435c492e3ad2ff3608f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.48.0/deslop-0.48.0-linux-arm64.tar.gz"
      sha256 "74b37d0fcc1b8b22d3e441e5349db5fb69d18c3e4383f28328137fd7468014ce"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.48.0/deslop-0.48.0-linux-x64.tar.gz"
      sha256 "c7d87bf327689b5fc869f3a5f2b826a9dfd49a170b482a4d0d01d8e2552afad0"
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
    assert_match "0.48.0", shell_output("#{bin}/deslop --version")
  end
end
