class GrpoRolloutXray < Formula
  desc "Zero-GPU offline GRPO/RLVR rollout forensics for verl, TRL, and OpenRLHF"
  homepage "https://github.com/sagox/grpo-rollout-xray"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/grpo-rollout-xray/releases/download/v0.1.0/grpo-rollout-xray-aarch64-apple-darwin.tar.gz"
      sha256 "4461f709c546850cbd79df826668aa3b8e82f0c689419b4019a5d91d360ff58b"
    else
      url "https://github.com/sagox/grpo-rollout-xray/releases/download/v0.1.0/grpo-rollout-xray-x86_64-apple-darwin.tar.gz"
      sha256 "bad584bf266dd16669ca87c917d45cdcd7ec1b20536570c125284c4915c7baf4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/grpo-rollout-xray/releases/download/v0.1.0/grpo-rollout-xray-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9c9803b1f5ba5714ecf86fdca70c08b08f29d2233b187f79e01783ee5a87830"
    else
      url "https://github.com/sagox/grpo-rollout-xray/releases/download/v0.1.0/grpo-rollout-xray-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bdf58e310ca9bee57a53d350c2469d73c16d28caf1ff027c405248caee26f102"
    end
  end

  def install
    bin.install "grpo-rollout-xray"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/grpo-rollout-xray --version")
  end
end
