# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.45.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.45.0/osprey-0.45.0-darwin-arm64.tar.gz"
      sha256 "5581835ddf3e51d7f8af42a2345a2c864ba5e81d1d52cc4b4011b7b17be35d50"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.45.0/osprey-0.45.0-linux-x64.tar.gz"
    sha256 "474cc55b530085945a4d796e154fdb16321cfbc0f098ca9ea13587c679d8e288"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.45.0", shell_output("#{bin}/osprey --version")
  end
end
