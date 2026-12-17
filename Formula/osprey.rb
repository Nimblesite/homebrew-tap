# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.44.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.44.0/osprey-0.44.0-darwin-arm64.tar.gz"
      sha256 "bba6943b3ba87468ef64197dce31cafd498a8b0da10d04b8c2ed737666dd32a9"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.44.0/osprey-0.44.0-linux-x64.tar.gz"
    sha256 "bd99bcf3308db8398f3d1dc4a00852d5cfb93d8bfa32a06f1875960da18f19ae"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.44.0", shell_output("#{bin}/osprey --version")
  end
end
