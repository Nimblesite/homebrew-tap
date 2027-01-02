class Mutantkit < Formula
  desc "Mutation testing for any language and any test tool"
  homepage "https://github.com/Nimblesite/mutantkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.8.0/mutantkit-0.8.0-darwin-arm64.tar.gz"
      sha256 "0a26de6d9531d4fa629312627ce9115ed03c2d4ea019ab059639fd747d8ea6fb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.8.0/mutantkit-0.8.0-linux-x64.tar.gz"
      sha256 "b6db3dad6e26fd6117baa96b22418daa0fd9b7588b4fb76b444f88d77aa19c87"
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
