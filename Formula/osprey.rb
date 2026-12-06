# typed: false
# frozen_string_literal: true
class Osprey < Formula
  desc "Osprey — a functional language with algebraic effects, fibers, and compile-time safety"
  homepage "https://ospreylang.dev"
  version "0.38.0"
  depends_on "llvm"

  on_macos do
    # Apple Silicon only — no Intel mac build (see release.yml matrix).
    on_arm do
      url "https://github.com/Nimblesite/osprey/releases/download/v0.38.0/osprey-0.38.0-darwin-arm64.tar.gz"
      sha256 "e578b107c81a2c91d280e1f4ed042e1d7497a3d0f5e88687da7a0666656f977f"
    end
  end

  on_linux do
    url "https://github.com/Nimblesite/osprey/releases/download/v0.38.0/osprey-0.38.0-linux-x64.tar.gz"
    sha256 "84e7deff3601a4682f2ca87ddc62dffed5240c604c933381019c25a2933eee15"
  end

  def install
    bin.install "osprey"
    lib.install Dir["lib*.a"]
  end

  test do
    assert_match "osprey 0.38.0", shell_output("#{bin}/osprey --version")
  end
end
