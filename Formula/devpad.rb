class Devpad < Formula
  desc "Zero-egress offline developer & AI-protocol workbench for terminal, browser, and MCP"
  homepage "https://github.com/sagox/devpad"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.3.0/devpad_v0.3.0_darwin_arm64.tar.gz"
      sha256 "f19911a3da64121fba35256bcebb23fdc7b3047e26ce5b1886fd827be611db49"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.3.0/devpad_v0.3.0_darwin_amd64.tar.gz"
      sha256 "5c8858aac5487980a7751d33ed0c756eb929e7468903851e70085fcec8df1e82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.3.0/devpad_v0.3.0_linux_arm64.tar.gz"
      sha256 "73f951975c70ae983439d3a16b95f3b3a8f7042093d6c2cafc6ec473e0f4e2e9"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.3.0/devpad_v0.3.0_linux_amd64.tar.gz"
      sha256 "2be1fd8bc4800e6c81155bcf1961ce36f9683299e000d24d3cd48f87912d8107"
    end
  end

  def install
    bin.install "devpad"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/devpad --version")
  end
end
