class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.31.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.1/eyepop-v0.31.1-aarch64-apple-darwin.tar.gz"
      sha256 "f8c078972e4e02525e2a5493da38fab7a23d6d061cb73536f991f31469759800"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.1/eyepop-v0.31.1-x86_64-apple-darwin.tar.gz"
      sha256 "1cc27b1fa37031369b24ff44b4afb8c6a4a2216a079fc341de5f108d510106e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.1/eyepop-v0.31.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e611ca604d82d75f477a3ab4d9c022f021a8b1c06882e45ce774880852ac6b5"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.31.1/eyepop-v0.31.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6b476495f31f8038f133970f4bb53c6453841f90df49e8705366b8c7ef66c61"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
