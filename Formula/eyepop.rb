class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.28.0/eyepop-v0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "7e21b22323feb907421125b7fd8a61960f887d5b6d8fe3f506728c52b3f677e4"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.28.0/eyepop-v0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "f192244216417d8275802acfcb43f004ce70a9b9f4734dca5eb352e7ae7822a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.28.0/eyepop-v0.28.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af55f7cb1014c47de4e97bc8dce4009bde549b766aebeee1407b308204d9d714"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.28.0/eyepop-v0.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d59623a509adfb76b5d4f29eeaf187e64d209f1c415d609bd89570241706917"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
