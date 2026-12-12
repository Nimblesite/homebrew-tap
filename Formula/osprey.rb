# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.40.2"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.40.2/osprey-0.40.2-darwin-arm64.tar.gz"
      sha256 "7f929cb86a01b9bc1a979c1840a83182969eb15e28e90231a0acd8f82a3b8cec"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.40.2/osprey-0.40.2-linux-x64.tar.gz"
    sha256 "52a871af439386dffce9984ea3357ad3b1b5b09c48bb20c94993c078f9e2ae23"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.40.2", shell_output("#{bin}/osprey --version")
  end
end
