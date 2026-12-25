class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.34.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.2/eyepop-v0.34.2-aarch64-apple-darwin.tar.gz"
      sha256 "c8addc3d8f4b33ccd147ca4b16f6cbf56cf6096340267339414f6d2070b8fba1"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.2/eyepop-v0.34.2-x86_64-apple-darwin.tar.gz"
      sha256 "34d2967474ae08575441589a79ac37e8be17ee3f9dcc55ae1f5a7272b2d68ff5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.2/eyepop-v0.34.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e43b1cd1363a304435909acb54205838e0f6d27c1fffa09cb3534218df95827"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.2/eyepop-v0.34.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "023f69e5efe175695c357b5d64938b4596962a7e1eb78fe4e957961a1cae7110"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
