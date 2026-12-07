class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.8.0"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.8.0/osprey-pkg-v0.8.0-darwin-arm64.tar.gz"
      sha256 "37e12a02862cf4e70e446bce1b5ade3232b09a2e83fc5aa0d26b94c9c3cfb3f9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.8.0/osprey-pkg-v0.8.0-linux-x64.tar.gz"
      sha256 "4f4e206d0e1b701a30518b5cb1bb83cc7375bc8cdc65cfcf67d19927900a3333"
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
