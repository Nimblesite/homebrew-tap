# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.44.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.44.1/osprey-0.44.1-darwin-arm64.tar.gz"
      sha256 "39fcd5d10f8115e8da958e6588410eda734585caa616c48fdfd0b297e6ac34a3"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.44.1/osprey-0.44.1-linux-x64.tar.gz"
    sha256 "c8b455d80f8f5e113787a3aebad6722b828f75ddd9e7f2152dc5663fdd42fc76"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.44.1", shell_output("#{bin}/osprey --version")
  end
end
