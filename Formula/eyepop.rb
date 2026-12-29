class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.38.0/eyepop-v0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "e0823db5af4af34f9704562547f131916971d56fab7d3ba137bf47de78903d9d"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.38.0/eyepop-v0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "a486642837246157897154134f88eec6c65b9cca0f24c2e794606c5a6429472c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.38.0/eyepop-v0.38.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc1132fb2bcaa535a0acb19ffe232bc438101d6e7f4366f7d56758459e24404f"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.38.0/eyepop-v0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5130caddecd05bba166b0fe22059da2f241fa19cf54b473c202f404c83ca87ad"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
