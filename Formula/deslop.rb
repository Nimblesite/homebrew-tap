class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.52.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.2/deslop-0.52.2-macos-arm64.tar.gz"
      sha256 "8158da7441ecc55b499b5a8ef2581cca64e6095078e4d9ff3a23c6d08348be2d"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.2/deslop-0.52.2-macos-x64.tar.gz"
      sha256 "1e16fb0f7f7b9555e533ecf8ebebbfaa1297d0520c8a0b20ed9027ede692603e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.2/deslop-0.52.2-linux-arm64.tar.gz"
      sha256 "37567b77e09a7135ed8b38e06f71d03ff2d73e0518c11743d0db77de2396e8a0"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.2/deslop-0.52.2-linux-x64.tar.gz"
      sha256 "d52823c7ac6d976b210c91f9d950d1d1d55e6b323695156b16d0b41b61720729"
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
    assert_match "0.52.2", shell_output("#{bin}/deslop --version")
  end
end
