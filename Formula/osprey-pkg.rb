class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.9.2"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.9.2/osprey-pkg-v0.9.2-darwin-arm64.tar.gz"
      sha256 "380d09ea1f9a5c2cc362c5239303131bb412c867eacd3cd3db3bef76e0859065"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.9.2/osprey-pkg-v0.9.2-linux-x64.tar.gz"
      sha256 "3244126ea06356ed5e3ffbb88bab4477efdee51bfbab517727e2de2e5d725192"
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
