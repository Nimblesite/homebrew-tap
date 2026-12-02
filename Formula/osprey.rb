# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.36.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.36.0/osprey-0.36.0-darwin-arm64.tar.gz"
      sha256 "ce4a90e0fd3d7d955ffdbe53b36b4263fe6ee0ad8dbad37b6c37bab433eb5070"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.36.0/osprey-0.36.0-linux-x64.tar.gz"
    sha256 "98cdab8a66bae052570f41414f9ca11c8ab07af3f20494d9cb899d84487078ec"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.36.0", shell_output("#{bin}/osprey --version")
  end
end
