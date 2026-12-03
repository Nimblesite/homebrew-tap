class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.49.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.49.0/deslop-0.49.0-macos-arm64.tar.gz"
      sha256 "a65b604712e99d94aadc2d503c9df592745559c5485629f6824a8c15efe2407f"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.49.0/deslop-0.49.0-macos-x64.tar.gz"
      sha256 "be6cd4e2996acbf69db78f54c06c96ae9bc3c1ab0ffb4811aa6eff72443ecfdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.49.0/deslop-0.49.0-linux-arm64.tar.gz"
      sha256 "5c4c30b359d8ec357248a29dce346e9ebb472b8ee3c571a0fd11b3d40ff7fd12"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.49.0/deslop-0.49.0-linux-x64.tar.gz"
      sha256 "59e5bb36775f5fd7db845e5a6edc4beb7db9148450bfa7510c4bf5fba9667df3"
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
    assert_match "0.49.0", shell_output("#{bin}/deslop --version")
  end
end
