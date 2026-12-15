class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.53.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.2/deslop-0.53.2-macos-arm64.tar.gz"
      sha256 "ea87179ba01db5b5ef0f042b26458e2e00f86d4dc28143251f07d6356f417f9a"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.2/deslop-0.53.2-macos-x64.tar.gz"
      sha256 "77d5d228bd26d9f425c4879719d90bd3984941d31426bb0fb2cd65364d6a1d56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.2/deslop-0.53.2-linux-arm64.tar.gz"
      sha256 "d16475213bfa951e4f27c217ccf4b2d0a44c998953ad9d899283400795877caa"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.53.2/deslop-0.53.2-linux-x64.tar.gz"
      sha256 "025a902f51ca71a778731693bd01e84f139bcf1fba69812a7e746acd44bab9d1"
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
    assert_match "0.53.2", shell_output("#{bin}/deslop --version")
  end
end
