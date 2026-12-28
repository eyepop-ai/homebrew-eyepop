class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.36.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.36.0/eyepop-v0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e3c46b8b5bdd761bc970b16818a01abf1ffc20d9a2821e6af4d0a6a777e0bf8"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.36.0/eyepop-v0.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "c57113147f1a6f3d435a76792053976f0226f8197e85d2c38f504d2fcd6ab65f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.36.0/eyepop-v0.36.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5a91b7608706c98373deaea1b88a2e326f3667503c027fef47227c0447c287e"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.36.0/eyepop-v0.36.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8ba305af1c1d4ca9f10a9f7187ec53a471bcbc4baa601d71f1a5a84320c3c9a"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
