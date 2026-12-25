class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.34.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.0/eyepop-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "47dff95613086eb4375459e29e7df74888492850a140bb2a5dd00b1542cbfd54"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.0/eyepop-v0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "88a50bda6c9acd171ed4e4d8bf038421c0bcd3cf4a086b80d7374ab6bc4a3f31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.0/eyepop-v0.34.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92dc31082a1272f9d445c8fa3aef403910f8809008b8ac4792f2483fa794e1ab"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.0/eyepop-v0.34.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c3de4d7c4b7b09d19efd44ed05d24520b8ed39f3dcf76c0565b361712ee36fe"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
