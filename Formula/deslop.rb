class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.47.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.47.0/deslop-0.47.0-macos-arm64.tar.gz"
      sha256 "e29e1b0252da4b31c04913c3ff4e39333b54cbf472c353d3c9349952526aebe8"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.47.0/deslop-0.47.0-macos-x64.tar.gz"
      sha256 "17420e4bb74dd9ba89b8a961fcdfe47daaa3569db25ab525db3b163b289b353a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.47.0/deslop-0.47.0-linux-arm64.tar.gz"
      sha256 "2f43afca38c75f59591d2225871f0065b40ae9c349afbc1cdb27e6340d6e3a2f"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.47.0/deslop-0.47.0-linux-x64.tar.gz"
      sha256 "167719d408a45d4bd0a6b099f6eeb8228b7bd632fdbd19bf5f047e325bdba80a"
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
    assert_match "0.47.0", shell_output("#{bin}/deslop --version")
  end
end
