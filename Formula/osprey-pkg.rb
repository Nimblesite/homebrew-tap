class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.7.0"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.7.0/osprey-pkg-v0.7.0-darwin-arm64.tar.gz"
      sha256 "ac320dd829094d7bc9e20ff647fe145d14476a9c50425126d9d39d2cedeffb66"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.7.0/osprey-pkg-v0.7.0-linux-x64.tar.gz"
      sha256 "dcee08e010439e8935ab35b3487276a62d352de076d69167ac770e9f4b9941b0"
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
