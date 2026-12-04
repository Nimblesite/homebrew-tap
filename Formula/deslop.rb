class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.52.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.0/deslop-0.52.0-macos-arm64.tar.gz"
      sha256 "c5b8603e53bffd6eaa4aa97bfd84299324253a67b65f7773701917b454f88570"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.0/deslop-0.52.0-macos-x64.tar.gz"
      sha256 "e46c919ba1475cc22a97133b90b2d12b8eeb651af6853d94dd053faebe556151"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.0/deslop-0.52.0-linux-arm64.tar.gz"
      sha256 "957a2f14f34b8ead5bbf4227a9f7410743ccd72367d91b68b84d5ed23336a7db"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.0/deslop-0.52.0-linux-x64.tar.gz"
      sha256 "5f378b63abb28c27983c9ebf62a127d6a7da8611a02f93c782c7896d0bbb329f"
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
    assert_match "0.52.0", shell_output("#{bin}/deslop --version")
  end
end
