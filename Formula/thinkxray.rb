class Thinkxray < Formula
  desc "Zero-LLM reasoning trace X-Ray, overthinking-loop detector, and tool-output grounding verifier"
  homepage "https://github.com/sagox/thinkxray"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.1.0/thinkxray-aarch64-apple-darwin.tar.gz"
      sha256 "73ec2e4d80d1612d4c800213fdbc6c661e997829b2ac86739adb20af85ae0523"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.1.0/thinkxray-x86_64-apple-darwin.tar.gz"
      sha256 "f8674eb287e248329008243f54042b4d4b3b475612e14340f22ddc91b17b2d70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.1.0/thinkxray-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44484281b23f6f091468aa80131113353c3a42cc4941dea4fecd22b74a45c817"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.1.0/thinkxray-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3478908c6b98e93ee8f0c1ea64b628440d7a31f9148523a2a9b83e90f88952a7"
    end
  end

  def install
    bin.install "thinkxray"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/thinkxray --version")
  end
end
