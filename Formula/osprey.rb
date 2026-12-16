# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.43.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.43.1/osprey-0.43.1-darwin-arm64.tar.gz"
      sha256 "8b7403536d0d4e582755268347d794aad9e90a01dbd76ed81b14f6b1a99edb55"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.43.1/osprey-0.43.1-linux-x64.tar.gz"
    sha256 "bae4621150017f107daceadcd17b70622b323e7bf2afc5fef78b7f1078e9cfa5"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.43.1", shell_output("#{bin}/osprey --version")
  end
end
