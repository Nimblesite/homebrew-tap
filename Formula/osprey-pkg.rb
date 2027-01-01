class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.17.3"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.17.3/osprey-pkg-v0.17.3-darwin-arm64.tar.gz"
      sha256 "7feddf42a49a2bff5fc34e8c86ca07cf45389c71f3dd6385a55bcf37e82c192a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.17.3/osprey-pkg-v0.17.3-linux-x64.tar.gz"
      sha256 "a8768f1a2ea45cd9ba7cc34fa76bfbaf475754eceffdd7c22ff76ff3b728537b"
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
