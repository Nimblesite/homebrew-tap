# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.52.2"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.52.2/osprey-0.52.2-darwin-arm64.tar.gz"
      sha256 "fcdadbe0a3f2c2fa6fcafcfc3627dc1c4461a7cf87882ef02548491762d5a067"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.52.2/osprey-0.52.2-linux-x64.tar.gz"
    sha256 "0699713cd29fc67faa094da1d319c374772f73ac0dda4c6e3c88ebe776361b66"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.52.2", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
