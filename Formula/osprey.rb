# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.42.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.42.0/osprey-0.42.0-darwin-arm64.tar.gz"
      sha256 "0cc3db6ca57fc30da30e3600444c1252ae9e99a1ddc25ea56516c9a899601969"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.42.0/osprey-0.42.0-linux-x64.tar.gz"
    sha256 "4e6abb8e3c3f9f8a4771001ac69fc64efa6d4ac64e0b803d7755b2e7c02803e0"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.42.0", shell_output("#{bin}/osprey --version")
  end
end
