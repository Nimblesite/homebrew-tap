class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.12.7"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.12.7/osprey-pkg-v0.12.7-darwin-arm64.tar.gz"
      sha256 "9abf19cdd77865cc7bb62e2bdafcd5e87fdebca76ec4a46207b5f851def0fc8f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.12.7/osprey-pkg-v0.12.7-linux-x64.tar.gz"
      sha256 "8ab14c47ac28e29e13b28d64a7d11048526f6304e9fdaec0bee6b889467d5543"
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
