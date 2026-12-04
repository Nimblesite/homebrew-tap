class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.2.1"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.2.1/osprey-pkg-v0.2.1-darwin-arm64.tar.gz"
      sha256 "bbc45df5582f70c6ebfb75a9da29c45429265759e56bd07e9f565c55a9fad192"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.2.1/osprey-pkg-v0.2.1-linux-x64.tar.gz"
      sha256 "9583234fb20a3b699c013c830022e6d83c79147416fac93fae94d8355fd0de81"
    end
  end

  def install
    if OS.linux?
      libexec.install "osprey-pkg"
      (bin/"osprey-pkg").write_env_script(libexec/"osprey-pkg",
                                         "LD_LIBRARY_PATH" => "#{Formula["openssl@3"].opt_lib}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}")
    else
      bin.install "osprey-pkg"
    end
  end

  test do
    assert_match "commands: ", shell_output("#{bin}/osprey-pkg help")
  end
end
