# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.37.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.37.0/osprey-0.37.0-darwin-arm64.tar.gz"
      sha256 "9925202811f573a39048f3233c0d710d101cbe488b2d8bb3db754f4fa3328d74"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.37.0/osprey-0.37.0-linux-x64.tar.gz"
    sha256 "9e1d74597fe8a3a29ca843821179cfd89d679fdbb45dd3f489d16f3a462f5aa0"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.37.0", shell_output("#{bin}/osprey --version")
  end
end
