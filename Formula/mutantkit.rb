class Mutantkit < Formula
  desc "Mutation testing for any language and any test tool"
  homepage "https://github.com/Nimblesite/mutantkit"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.5.1/mutantkit-0.5.1-darwin-arm64.tar.gz"
      sha256 "f3587b4cd67f877df008c81b0c47cc6f62d967343b5e7d1f9091a9293f610587"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.5.1/mutantkit-0.5.1-linux-x64.tar.gz"
      sha256 "5c822336f4b217ae18485e7f79fe2a1086f9ad3fcf8212f039e2ebbfa9a4c5f6"
    end
  end

  def install
    bin.install Dir["mutantkit*"]
  end

  test do
    %w[mutantkit mutantkit-python mutantkit-ospreyast mutantkit-antt].each do |program|
      assert_equal "#{program} #{version}", shell_output("#{bin}/#{program} --version").strip
    end
  end
end
