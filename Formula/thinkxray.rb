class Thinkxray < Formula
  desc "Zero-config coding-agent session, Stop hook, token-burn & loop X-Ray"
  homepage "https://github.com/sagox/thinkxray"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.3.0/thinkxray-aarch64-apple-darwin.tar.gz"
      sha256 "23306c04ccce58f2f2cae7488b1c0ad298c1ca5a85125da40a9014fb0af73f3c"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.3.0/thinkxray-x86_64-apple-darwin.tar.gz"
      sha256 "09e87897a49498cf318685bfdf77c4714c6f9b7a2ca1384b45cf85a4f8c885e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.3.0/thinkxray-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63a78da312b37a8f4d4b85e317b93fec9edb7dd8519233a3f56aec00a1104df1"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.3.0/thinkxray-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d40c0d8eefce8ee07c857b49e0837c31e627f9878c3907a25501d84347923616"
    end
  end

  def install
    bin.install "thinkxray"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/thinkxray --version")
  end
end
