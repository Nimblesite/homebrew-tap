class OspreyPkg < Formula
  desc "Osprey package manager client"
  homepage "https://packages.ospreylang.dev"
  version "0.16.0"
  license "MIT"

  depends_on "openssl@3"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.16.0/osprey-pkg-v0.16.0-darwin-arm64.tar.gz"
      sha256 "f3c34ff6edeb638377a0ab2788de1d23eb9a87fdbdf93b0c49d40bcf65cf782e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/osprey-packages/releases/download/v0.16.0/osprey-pkg-v0.16.0-linux-x64.tar.gz"
      sha256 "694fa447ee040194f733b0a628779ea05f96eb52f45f2916b16f6a43b1ee1e7b"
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
