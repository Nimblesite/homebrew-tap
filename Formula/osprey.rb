# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.47.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.47.0/osprey-0.47.0-darwin-arm64.tar.gz"
      sha256 "e20fefd0c7d277c6f82a54ceb97dbc7756b13213b64c9b2d6685fc39cd3b9072"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.47.0/osprey-0.47.0-linux-x64.tar.gz"
    sha256 "9cebf7732a25604154d7f7164d3d7988d1eb8e6c7a63b9ab2cff83596c804827"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.47.0", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
