# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.40.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.40.1/osprey-0.40.1-darwin-arm64.tar.gz"
      sha256 "e299409806ee4d0de9aca9fb3c3a297245fd5bf2504c66be9eafdedd77fc3a3d"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.40.1/osprey-0.40.1-linux-x64.tar.gz"
    sha256 "0b00543649db553e1d93d900ff27240be74883c4e6c7f727e774f7c3c0d08a28"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.40.1", shell_output("#{bin}/osprey --version")
  end
end
