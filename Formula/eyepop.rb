class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.33.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.1/eyepop-v0.33.1-aarch64-apple-darwin.tar.gz"
      sha256 "e79bcae5ce19c10bc80e0ca0659dfadb1f6f03fbaba74b6d5ae614283f5151fd"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.1/eyepop-v0.33.1-x86_64-apple-darwin.tar.gz"
      sha256 "e857291a6d4f5d3096ea2ca336fe506d1469514411d42a760065c93fe25218a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.1/eyepop-v0.33.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84e22212c64bead7298667588c52eac01a9246150a6211d08ee2b4978613d94e"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.33.1/eyepop-v0.33.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c0c89f465f34d9453c3a993311416e76f0c9c0e8b1fa1b0011b761603b01ba3"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
