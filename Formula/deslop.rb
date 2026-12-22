class Deslop < Formula
  desc "Live duplicate-code analysis server for AI coding agents"
  homepage "https://github.com/Nimblesite/Deslop"
  version "0.54.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.54.0/deslop-0.54.0-macos-arm64.tar.gz"
      sha256 "1b792ec958e1f7795d33f69dfb0bc0cad9e387051e97af02f6f6d6cd44882050"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.54.0/deslop-0.54.0-macos-x64.tar.gz"
      sha256 "e96064de2fda73e132b98776a4f7c19fbcde354e60cf7b714ba9749ed2d252b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.54.0/deslop-0.54.0-linux-arm64.tar.gz"
      sha256 "9192139cb0a117f2b1a5d45cb1d9cec78f8426eebf41f4d7b8848e30ff6f48b2"
    end
    on_intel do
      url "https://github.com/Nimblesite/Deslop/releases/download/v0.54.0/deslop-0.54.0-linux-x64.tar.gz"
      sha256 "c12425bcd9d694af846f93e13867ffe28fcf8af4d03f556a1da542fc86d2d22d"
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
    assert_match "0.54.0", shell_output("#{bin}/deslop --version")
  end
end
