# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.51.2"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.51.2/osprey-0.51.2-darwin-arm64.tar.gz"
      sha256 "69e529ab67d9ca5b4fc82b521c6f39a09906194dd7dbb3e654e261a547721907"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.51.2/osprey-0.51.2-linux-x64.tar.gz"
    sha256 "f3219d8115cd94eda5b01cd39731a626d0b4f7060ad6ce4d460d9277ae059bc0"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.51.2", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
