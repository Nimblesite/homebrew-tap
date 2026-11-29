# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.35.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.35.0/osprey-0.35.0-darwin-arm64.tar.gz"
      sha256 "0f7b6251a343b50b434a54ab9bca558dd6b2cb60763d7cd0d1d6aa5859e0e3dd"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.35.0/osprey-0.35.0-linux-x64.tar.gz"
    sha256 "ede870df5e4460d42cb9652db32d90c665ad3770117283cbee0a052c401cbe3f"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.35.0", shell_output("#{bin}/osprey --version")
  end
end
