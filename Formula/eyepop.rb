class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.39.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.0/eyepop-v0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e01cb47fd8111ab6128376bf44e17b4b688beeea0ecbe183fd562f88155fbc9"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.0/eyepop-v0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "67f688bcb96262835b0e3919d2884a4b6acfaa9981df5368fb1eb16d5592e748"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.0/eyepop-v0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cba814c64a18fbbaf259c289b6b8b7010cccd6063d185384ad9610750bda927d"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.0/eyepop-v0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06cb0ad4c8db28d284f859f88cc39373df1b3438a412908102af7e19d0ffd572"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
