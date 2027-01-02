class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.55.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.55.0/deslop-0.55.0-macos-arm64.tar.gz"
      sha256 "6df8e4224b42722a285fd8fd4099226f9d29b204520ea0d4688c7915f0b91ef7"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.55.0/deslop-0.55.0-macos-x64.tar.gz"
      sha256 "75f75edd1665ab54433202158e48296bc0a5eeab258af43ea530b340729bb3b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.55.0/deslop-0.55.0-linux-arm64.tar.gz"
      sha256 "39d93d79115191ae08005929341977d009777eecdcbd1a0ed846922f94eddea3"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.55.0/deslop-0.55.0-linux-x64.tar.gz"
      sha256 "6a209c4f97f12e34a1c01a91799ceb77b93d6d5c27f4a443f5bd530f38ce8eaa"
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
    assert_match "0.55.0", shell_output("#{bin}/deslop --version")
  end
end
