class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.9.3"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.9.3/osprey-pkg-v0.9.3-darwin-arm64.tar.gz"
      sha256 "c7bc071845ab6b67dfc20ca808603f4d4c05f142236778572d50696f62f7e2aa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.9.3/osprey-pkg-v0.9.3-linux-x64.tar.gz"
      sha256 "c6bb95d39fba79c80b88b0d1eef7a3a7d40cbe26532ecc3e5afc73b516cab971"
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
