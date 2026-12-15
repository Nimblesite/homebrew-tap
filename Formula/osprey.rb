# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.42.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.42.1/osprey-0.42.1-darwin-arm64.tar.gz"
      sha256 "e52a63dae116a6835f263cded59d79117c7dc69c4ac98f8e14fa83af4978a472"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.42.1/osprey-0.42.1-linux-x64.tar.gz"
    sha256 "18ee4b4aa63050fcc95853201549a1e61e78a2c6e4eeaa701af1d518436edb55"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.42.1", shell_output("#{bin}/osprey --version")
  end
end
