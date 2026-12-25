class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.34.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.1/eyepop-v0.34.1-aarch64-apple-darwin.tar.gz"
      sha256 "65f96435d436a040bee00f40631f03367f3631062eda8707dd7cfd5f2ba698d9"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.1/eyepop-v0.34.1-x86_64-apple-darwin.tar.gz"
      sha256 "2725be484dfd19175922e3b0bdd339f841707530973c7f60eb3043f7f3482185"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.1/eyepop-v0.34.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25efc037316029a9bd3fa0900d5df466e5d9a32b577b13d0ae5c2ffb59d3fab1"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.34.1/eyepop-v0.34.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a211cdedb474dc0c4c5cec44988eb06b23e16fe54f1488c10b9e69a670fbf8dc"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
