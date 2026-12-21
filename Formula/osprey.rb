# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.51.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.51.0/osprey-0.51.0-darwin-arm64.tar.gz"
      sha256 "e1d8b3b1988e4a403e4de3d1c3cbb05cf2b86ce216d56d97a37568826e197703"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.51.0/osprey-0.51.0-linux-x64.tar.gz"
    sha256 "7e65aceafae0309227f8fc67accb5d6ff274243e5d7244526a29496dd0868972"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.51.0", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
