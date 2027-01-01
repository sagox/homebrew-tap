class Honeyenv < Formula
  desc "Active HMAC-SHA256 canary keys, PreToolUse blocker & HTTP tarpit for AI coding agents"
  homepage "https://github.com/sagox/honeyenv"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/honeyenv/releases/download/v0.1.0/honeyenv-aarch64-apple-darwin.tar.gz"
      sha256 "05c8251772696c7b24d2b00f44e931c5bd4f8ab489c95c4a7c05b7d74a080b6b"
    else
      url "https://github.com/sagox/honeyenv/releases/download/v0.1.0/honeyenv-x86_64-apple-darwin.tar.gz"
      sha256 "20249bc8351624d70e33be6df7ca3b053d716e31d7f6134ef81a40292252cd40"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/honeyenv/releases/download/v0.1.0/honeyenv-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9712cbfc5216b968a8032a125670c06c161ea473a8bdec2ad6b667e3d26fb99"
    else
      url "https://github.com/sagox/honeyenv/releases/download/v0.1.0/honeyenv-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b3d4e09e79d7191fd18cef0d64b83ab44e878741556dde0f85d10cd0d2a9d86"
    end
  end

  def install
    bin.install "honeyenv"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/honeyenv --version")
  end
end
