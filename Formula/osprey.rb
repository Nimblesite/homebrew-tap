# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.46.3"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.46.3/osprey-0.46.3-darwin-arm64.tar.gz"
      sha256 "ba52c1cde5256d6bd7346ab6692cd16906046d098731c29a99e565bc3d09281a"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.46.3/osprey-0.46.3-linux-x64.tar.gz"
    sha256 "15a5b6570c9077dd9debbaec9c71dfec82d25ed600968b60a9412c5553f3fc05"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.46.3", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
