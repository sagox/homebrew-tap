class Devpad < Formula
  desc "Zero-egress offline developer & AI workbench — secret redactor, keygen, JSON->Go/TS, MCP/SSE/LLM tokens"
  homepage "https://github.com/sagox/devpad"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.4.1/devpad_v0.4.1_darwin_arm64.tar.gz"
      sha256 "5a1c9d9b61e6d252be92a8181e36f6c21e9f094e196ceb80bfc7ae815fc86e4a"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.4.1/devpad_v0.4.1_darwin_amd64.tar.gz"
      sha256 "e0fd4f9bfb942419ae06e7378db6ac6d7d992dee2b68dbd33fd9e41cb0a05bb5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.4.1/devpad_v0.4.1_linux_arm64.tar.gz"
      sha256 "a53d1455ede1c62e82ca8e435280c6d8de27da2c5694e6872528c55cba813c54"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.4.1/devpad_v0.4.1_linux_amd64.tar.gz"
      sha256 "02846bc0b6e4aed25c74369c2a81c9ba50dc1e223f54de48e2d1b573e1979e87"
    end
  end

  def install
    bin.install "devpad"
  end

  test do
    assert_match "0.4.1", shell_output("#{bin}/devpad --version")
  end
end
