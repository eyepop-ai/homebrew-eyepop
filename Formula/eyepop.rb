class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.37.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.37.0/eyepop-v0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "f7e723e603ad5af7c835546ae6e3ea9d83c761e92078eee9b8ddbcabf7a841bc"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.37.0/eyepop-v0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "35bb59f1ddb50d1fc345bb213ebd1187fbc221e2cba7a8a555a6166c02bc36c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.37.0/eyepop-v0.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb5fba196016cee41012c7ef52d1ba4f54558cfb3896b8a3278517cb26ac37fd"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.37.0/eyepop-v0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37e0aa60d2174c8de370cc663ef49b805b74795e3a1472df0137590b94e678c2"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
