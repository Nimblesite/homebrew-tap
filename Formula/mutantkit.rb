class Mutantkit < Formula
  desc "Mutation testing for any language and any test tool"
  homepage "https://github.com/Nimblesite/mutantkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.7.0/mutantkit-0.7.0-darwin-arm64.tar.gz"
      sha256 "8a4eb5ac75f01036e54bf28f5a84fe9c70a5d2ea372d89d87e1c6918edce4f46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Nimblesite/mutantkit/releases/download/v0.7.0/mutantkit-0.7.0-linux-x64.tar.gz"
      sha256 "fd709d0d33ea57afa581a123e8f8ed353853c310b43392f8e614373aa3cafb13"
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
