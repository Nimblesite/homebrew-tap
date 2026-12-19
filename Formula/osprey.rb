# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.46.2"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.46.2/osprey-0.46.2-darwin-arm64.tar.gz"
      sha256 "b5ec1903a628d1dbaef3a2a6957f98a58d109cb179fe051545b83e94bfe8df09"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.46.2/osprey-0.46.2-linux-x64.tar.gz"
    sha256 "cb2b5bd3656abf44530f9acb695b01fd1a6bdbc5ff4dc87fbc93b49c79a39a8c"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.46.2", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
