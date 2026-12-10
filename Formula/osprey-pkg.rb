class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.10.2"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.10.2/osprey-pkg-v0.10.2-darwin-arm64.tar.gz"
      sha256 "4f9b60a16e6d89a7e1749fd1fb64d8c28005748bc14538f91ff6ba1e29f17688"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.10.2/osprey-pkg-v0.10.2-linux-x64.tar.gz"
      sha256 "390aba307240e45a560f50ab008cc8fb0911d1c15d42c9f890cee427dd6f13a7"
    end
  end

  def install
    if OS.linux?
      libexec.install "osprey-pkg"
      libraries = "#{formula_opt_lib("openssl@3")}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
      (bin/"osprey-pkg").write_env_script(libexec/"osprey-pkg", "LD_LIBRARY_PATH" => libraries)
    else
      bin.install "osprey-pkg"
    end
  end

  test do
    assert_match "commands: ", shell_output("#{bin}/osprey-pkg help")
  end
end
