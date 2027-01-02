# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with typed effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.52.4"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.52.4/osprey-0.52.4-darwin-arm64.tar.gz"
      sha256 "30a96ee105dc31bb0db4a053fca4fbf8600e478c072c94827feca26c82f7a509"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.52.4/osprey-0.52.4-linux-x64.tar.gz"
    sha256 "cef1ae02ee77e6675006a5171315b8affb830fe2119c7a8e38c51aa518e2f27f"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.52.4", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
