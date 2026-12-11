# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.39.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.39.1/osprey-0.39.1-darwin-arm64.tar.gz"
      sha256 "6f42e261e68b098f1c687c1dd03ffb1ade8afffff51af07fe502de99c9a1455c"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.39.1/osprey-0.39.1-linux-x64.tar.gz"
    sha256 "7f62292d7abccaee28da666c2a52675f67ba24ac95d9535a9682ff9c442f8acb"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.39.1", shell_output("#{bin}/osprey --version")
  end
end
