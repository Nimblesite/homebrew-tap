# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.49.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.49.0/osprey-0.49.0-darwin-arm64.tar.gz"
      sha256 "f3708795dac1a36113b9e026541b021f8f31a63cc683a3ced64c52ccb4eac35e"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.49.0/osprey-0.49.0-linux-x64.tar.gz"
    sha256 "0b26d80c9c2939f6f5fdb4d9e7937a74ed36347ba145f94f726fa8786f809145"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.49.0", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
