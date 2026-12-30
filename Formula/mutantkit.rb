class Mutantkit < Formula
  desc "Mutation testing for any language and any test tool"
  homepage "https://github.com/Nimblesite/mutantkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.6.0/mutantkit-0.6.0-darwin-arm64.tar.gz"
      sha256 "1456404c3e7b5324b93309b85e054de98a33b6c93d5f91a30a71ce91c482f075"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.6.0/mutantkit-0.6.0-linux-x64.tar.gz"
      sha256 "598d1f392cb35983e1bb6e3567ecb6fa92c3249dc397a8bec9867308276a58d2"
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
