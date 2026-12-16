class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.30.0/eyepop-v0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "d316d1aea455417472012a988fb30f150fcdbe392660cb126d88d92a006d4db9"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.30.0/eyepop-v0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "4beaba431a4275562af432c946dc0eb8cdd7047ac7651c17f2508a2d19b7e239"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.30.0/eyepop-v0.30.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "278771a6656f7964bd844205af66277d5633a98a5633ef4ca1379b6e6f386b5c"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.30.0/eyepop-v0.30.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "213f597f92ef3fc6f1700191d0800e660c4bb0be4f42550c54ff8a3ae5c6a2c9"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
