# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.52.3"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.52.3/osprey-0.52.3-darwin-arm64.tar.gz"
      sha256 "a003fa08f126cc9a21daf091c6972b82165e78031a2bd114c26b70a84e891554"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.52.3/osprey-0.52.3-linux-x64.tar.gz"
    sha256 "b3f31140c0b8722da185cf451663f6e3f3090017b3ab82d37a6e58bca32fa1d0"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.52.3", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
