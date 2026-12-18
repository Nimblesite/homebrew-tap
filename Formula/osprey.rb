# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.46.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.46.1/osprey-0.46.1-darwin-arm64.tar.gz"
      sha256 "9650b20ad80064ade32b1cdfbadc82211edd0200029f2ef9f56765dc10c39a09"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.46.1/osprey-0.46.1-linux-x64.tar.gz"
    sha256 "93480e9c2b5943e9afb87beaaa727661ac69b43116d1ad15c3aa84b48dd7ad73"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.46.1", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
