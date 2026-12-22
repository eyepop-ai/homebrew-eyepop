class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.0/eyepop-v0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "2f6d88181828cbe1d237b93ac7e0371c5e4ed8ee62739884437bb316850c7adc"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.0/eyepop-v0.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "10322005771f27f1ba5b863b0f6c7d412f66a43254ce7aa36a5d3a28dfa25052"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.0/eyepop-v0.33.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2269336b9682870b64f5206ef2b291ca0e8494c77d43e56dca6a747c802232b2"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.0/eyepop-v0.33.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b35468d55706c6cff4f3f77876a226421e0f5fc9b3ec54a7c852fa58d52c612"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
