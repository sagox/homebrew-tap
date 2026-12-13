class Devpad < Formula
  desc "Zero-egress offline developer workbench for your terminal and browser"
  homepage "https://github.com/sagox/devpad"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.2.0/devpad_v0.2.0_darwin_arm64.tar.gz"
      sha256 "4f7369220d361333453cc65ec1ab75b47a2301b90b269141056a210827af1c28"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.2.0/devpad_v0.2.0_darwin_amd64.tar.gz"
      sha256 "1fe59f06b50758ac964d953da254e94d24dca5b455549f662023d6adf13854f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.2.0/devpad_v0.2.0_linux_arm64.tar.gz"
      sha256 "64ce06cfcb8ffabedf74ddca4f53b51a3c7cff53dee58749536d92588913a0c3"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.2.0/devpad_v0.2.0_linux_amd64.tar.gz"
      sha256 "dbf787d54d862308dae51875bf2ef5e4997d5cbdeac6ffd07a946075a7eae75d"
    end
  end

  def install
    bin.install "devpad"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/devpad --version")
  end
end
