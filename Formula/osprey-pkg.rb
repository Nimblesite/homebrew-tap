class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.13.1"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.13.1/osprey-pkg-v0.13.1-darwin-arm64.tar.gz"
      sha256 "c2ea70c62c67e1d0ac7309e6fe9b04ea1b0f95e01d77d2c18803ea1f7b019952"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.13.1/osprey-pkg-v0.13.1-linux-x64.tar.gz"
      sha256 "e84506873698bb82d0cf74f60b4e45cbb461b58644a5a72569e1d84cabba003a"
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
