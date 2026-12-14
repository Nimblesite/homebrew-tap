# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.41.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.41.1/osprey-0.41.1-darwin-arm64.tar.gz"
      sha256 "1a141afb3cae5ab7abddd13e5de1be18e7b957887b3dc799b8af387a7d690c28"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.41.1/osprey-0.41.1-linux-x64.tar.gz"
    sha256 "439aa50199e41cda019d64afe07c262922c4ee3fc82b54cde69aa65e28e63b1c"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.41.1", shell_output("#{bin}/osprey --version")
  end
end
