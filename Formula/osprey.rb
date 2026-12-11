# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.39.2"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.39.2/osprey-0.39.2-darwin-arm64.tar.gz"
      sha256 "63a96128a0e67b3e300506f07228ef7e37b01d946175df51ee66bbd84a6b59a5"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.39.2/osprey-0.39.2-linux-x64.tar.gz"
    sha256 "30087c575a6faecdc87a3530fbf7f9721f1710eee0e9a83714c8349fcc5856e3"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.39.2", shell_output("#{bin}/osprey --version")
  end
end
