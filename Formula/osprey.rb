# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.41.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.41.0/osprey-0.41.0-darwin-arm64.tar.gz"
      sha256 "8ee593c5582872bcf53b7da6b3409660bc5ab7874ebfe91368fc5a96774a9f3b"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.41.0/osprey-0.41.0-linux-x64.tar.gz"
    sha256 "457d4a808eabc1eb7eef032c23f998d5a047cccf19a5630540be3f0d66f10cff"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.41.0", shell_output("#{bin}/osprey --version")
  end
end
