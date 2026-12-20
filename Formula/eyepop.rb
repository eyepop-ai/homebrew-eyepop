class Eyepop < Formula
  desc "CLI for interacting with the EyePop AI platform"
  homepage "https://eyepop.ai"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.32.0/eyepop-v0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd2b14bee114d739d2fc7ce36fe518928c209d69a4bd395a5d44683fd643ada8"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.32.0/eyepop-v0.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "10192639a67f9b172f7f9a25ab57e93cd78db043a134abcbe326d6c78c2075ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.32.0/eyepop-v0.32.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6424a352aeeb111f727399d182e9bad685f98645b54e00f59ff42cbb1f71e5b2"
    end
    on_intel do
      url "https://github.com/eyepop-ai/homebrew-eyepop/releases/download/v0.32.0/eyepop-v0.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07063212894742748cb5b12d4a65a77c1253b608220a7e68966992ea77bd09c2"
    end
  end

  def install
    bin.install "eyepop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyepop --version")
  end
end
