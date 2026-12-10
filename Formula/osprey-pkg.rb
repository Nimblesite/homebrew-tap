class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.10.4"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.10.4/osprey-pkg-v0.10.4-darwin-arm64.tar.gz"
      sha256 "e0ad57acbb0ee1602e688aa572e462f7d98ca51a6063691aa183eb0b68f3133c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.10.4/osprey-pkg-v0.10.4-linux-x64.tar.gz"
      sha256 "2e87e67ae5333f9c63f1cb507ef11d13f0a0eb1cadc29ce5380ac202d9893639"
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
