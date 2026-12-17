class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.0/eyepop-v0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "6bd66df33d3d865c3b3b55507b064fad3af212a7dfae15de1205b0ead4647e3c"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.0/eyepop-v0.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "607e88b53508e961b619321de6d07488a3b5fde69c870c7185458e5fad83d290"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.0/eyepop-v0.31.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "401422c36ad6539b43e717fc4fc8c4803b980cb905acd7d0dca111340fdf5205"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.0/eyepop-v0.31.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c089d62e5b527deb8d70f1492c72c15500e6d92c21f7afba87b7821f6525355"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
