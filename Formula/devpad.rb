class Devpad < Formula
  desc "Zero-egress offline developer & AI workbench — secret redactor, keygen, JSON->Go/TS, MCP/SSE/LLM tokens"
  homepage "https://github.com/sagox/devpad"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.4.0/devpad_v0.4.0_darwin_arm64.tar.gz"
      sha256 "1ec36a458f1edf46d9743493076722f14f9b529d762e7a4a7db39c6fea9551b1"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.4.0/devpad_v0.4.0_darwin_amd64.tar.gz"
      sha256 "dacc885bf6c8eac32565b606432afe5026a24a0e3105f8ddcb6cac113345c3af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.4.0/devpad_v0.4.0_linux_arm64.tar.gz"
      sha256 "4c7f4dc458cfc352df89d37b5f00b8dc8a7ab2b65431c0fc7627c9ebfb9df7f6"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.4.0/devpad_v0.4.0_linux_amd64.tar.gz"
      sha256 "57bb6838b6cc6b89fd7d9c4f5581d6d07c7304d05a806eadcf94894046cf3a25"
    end
  end

  def install
    bin.install "devpad"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/devpad --version")
  end
end
