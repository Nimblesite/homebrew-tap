# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.46.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.46.0/osprey-0.46.0-darwin-arm64.tar.gz"
      sha256 "d0c8a2acdc2a05bef7c512f6b018febe9e7e325639ee158c8899caa8ffc3693f"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.46.0/osprey-0.46.0-linux-x64.tar.gz"
    sha256 "c4b3b00d4da6c22ab0ff2c68b8b9ea98a886db2d991db89c3249cfa896655d03"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.46.0", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
