class Devpad < Formula
  desc "Zero-egress offline developer workbench for your terminal and browser"
  homepage "https://github.com/sagox/devpad"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.1.1/devpad_v0.1.1_darwin_arm64.tar.gz"
      sha256 "66285b8547448147e8a30d1639e510ab00c6b75a4570610d8e2b788e95d9d208"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.1.1/devpad_v0.1.1_darwin_amd64.tar.gz"
      sha256 "1eeb288aa77b1447c24b8bba2d9222e3c83afd7d06b7a84c38f8e1d7f12a766a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/devpad/releases/download/v0.1.1/devpad_v0.1.1_linux_arm64.tar.gz"
      sha256 "99ebef8ba482e9cbe87563fdcb03e6a188fc2c623c78ec3b98dfede9528a8b73"
    else
      url "https://github.com/sagox/devpad/releases/download/v0.1.1/devpad_v0.1.1_linux_amd64.tar.gz"
      sha256 "77fb11974746784073c9d7c9cb725cfd40a3d1fdc5b57c83aeb2d73bfff37388"
    end
  end

  def install
    bin.install "devpad"
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/devpad --version")
  end
end
