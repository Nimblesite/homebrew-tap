# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.37.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.37.1/osprey-0.37.1-darwin-arm64.tar.gz"
      sha256 "73344c0b884536ff0c27af9092908d4b39de121b547f59284403d4f202267692"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.37.1/osprey-0.37.1-linux-x64.tar.gz"
    sha256 "fe7762d8c1b33b8e301bdedf58e74226b08a0c78e158664c3dce0193a92578bb"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.37.1", shell_output("#{bin}/osprey --version")
  end
end
