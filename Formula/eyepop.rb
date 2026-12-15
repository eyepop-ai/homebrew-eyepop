class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.29.0/eyepop-v0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "796c50bce87da6fb98fd36dccc5d55807d55917544ee9438f796d0b3d30f72a3"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.29.0/eyepop-v0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "6b7a27b6c7373350e525027944bc618957b01af02979d604d90fc29ea3750188"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.29.0/eyepop-v0.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1763b88e94a38b170345f05708d9220271021d3a213086514e2d3d5350ff79a"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.29.0/eyepop-v0.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f3c0d93a807d0ffb59249a68b490c9316c12afb26d67e2be097536840aef4c5"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
