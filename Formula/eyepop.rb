class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.39.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.1/eyepop-v0.39.1-aarch64-apple-darwin.tar.gz"
      sha256 "d4aa3ab31fad0ef24df14c5ff8e9c258c9971e8f1aab092b5e706de58bb5523e"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.1/eyepop-v0.39.1-x86_64-apple-darwin.tar.gz"
      sha256 "81aa4338ef67343ea5ae0d43aa013012b7641537dc598aa99cfd3d5b3de0e546"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.1/eyepop-v0.39.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17d1379835788602cf6014716a84c2faf8b21c425bcf4d14b9dbb4d27008214b"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.39.1/eyepop-v0.39.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "152e3bd8d867e309605dd78fbf633d244f2ddec3b4239eff43c54e0703d6dd41"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
