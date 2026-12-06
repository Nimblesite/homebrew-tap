class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.6.1"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.6.1/osprey-pkg-v0.6.1-darwin-arm64.tar.gz"
      sha256 "b7d1977b015e60506ccfe39cedb7d6f58b2eb06a7105e269bf30a9f499f54674"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.6.1/osprey-pkg-v0.6.1-linux-x64.tar.gz"
      sha256 "2f4c5257e1b3b9f9183dc85d4fd96dbce51d1957ddf90044b99cfd3862b40fc3"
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
