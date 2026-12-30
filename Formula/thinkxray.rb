class Thinkxray < Formula
  desc "Zero-config coding-agent dashboard, MCP schema bloat doctor (mcp-audit) & Stop hook"
  homepage "https://github.com/sagox/thinkxray"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.5.0/thinkxray-aarch64-apple-darwin.tar.gz"
      sha256 "e6531e0f6661e6855ebc6340e8e5635e137ade5aea2fca63d42f43b85d0ac638"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.5.0/thinkxray-x86_64-apple-darwin.tar.gz"
      sha256 "5e4181538a042e87a6b70eb73e33cb9de2534b1fa559548ab208c1f1cadc70df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.5.0/thinkxray-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24f5b035feecaa95af1168769c26ce9687b1a99fb7dac614c95c7869f4dd6668"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.5.0/thinkxray-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a136036cb3dd3e445bfff96417f1972f8f5926b3844fb63efc5ff5f6ac0f35a1"
    end
  end

  def install
    bin.install "thinkxray"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/thinkxray --version")
  end
end
