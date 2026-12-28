class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.35.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.35.0/eyepop-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "26bce229f40148f310a7dd7a4472f19e48f427a562fdd6e5ba071ac074f2d238"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.35.0/eyepop-v0.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "e6d6290cb79d54b4c3da2d53862e8a56d0ed7ff14551048ea8641860fa1764dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.35.0/eyepop-v0.35.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dba56ce7c20993385b2b553a1df8261c83a64660a07a524044b9eed361077c71"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.35.0/eyepop-v0.35.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06493a070a9a18a7517bf705ab6f48c484d9e1e70525ade04e5ee1aeb2625edc"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
