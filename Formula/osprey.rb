# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.52.1"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.52.1/osprey-0.52.1-darwin-arm64.tar.gz"
      sha256 "a8bf2c5c9089dc8b4f06dfbdf7a6962e55a7736506799a7831751545cf1fe51c"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.52.1/osprey-0.52.1-linux-x64.tar.gz"
    sha256 "6d76af0faa5be461a740aa1c9e871e4e26e3a0ddba20e43c461e08f9a9cae057"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a", "lib*.bc", "lib*.so"]
    pkgshare.install "wasi-shim.mjs", "proof-tools"
  end

  test do
    assert_match "osprey 0.52.1", shell_output("#{bin}/osprey --version")
    assert_predicate lib/"libosprey_runtime_klee_gc.bc", :exist?
    assert_predicate lib/"libosprey_runtime_klee_arc.bc", :exist?
    assert_predicate lib/"libosprey_gc_roots.so", :exist?
    assert_predicate pkgshare/"wasi-shim.mjs", :exist?
    assert_predicate pkgshare/"proof-tools/ir_lean", :executable?
  end
end
