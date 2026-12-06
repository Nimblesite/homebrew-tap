class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.52.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.1/deslop-0.52.1-macos-arm64.tar.gz"
      sha256 "59febd7bdd5e4a84834f61db4e6cb45d6251945a99854abe4751e6980accf7ee"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.1/deslop-0.52.1-macos-x64.tar.gz"
      sha256 "88794d8b6951079f2cb33bb9491f26aba809e197cce7c6b877459cfc93502cae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.1/deslop-0.52.1-linux-arm64.tar.gz"
      sha256 "ede770d5b5384d4c119f4c132d344d7001525478cea00899cf9642a6a13414eb"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.52.1/deslop-0.52.1-linux-x64.tar.gz"
      sha256 "7caa98c12299344194e8545a53c4e5c115878eb0329fbd9a2226b9694ab9589e"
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
    assert_match "0.52.1", shell_output("#{bin}/deslop --version")
  end
end
