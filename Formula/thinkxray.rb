class Thinkxray < Formula
  desc "Zero-config coding-agent session, Stop hook, local UI, cache-drop & loop X-Ray"
  homepage "https://github.com/sagox/thinkxray"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.4.0/thinkxray-aarch64-apple-darwin.tar.gz"
      sha256 "090db9827b15fa8f5a2619b8cc6c544f0640d3eecdc4ff047645d27e967217ab"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.4.0/thinkxray-x86_64-apple-darwin.tar.gz"
      sha256 "5fc02940ece3fa231252b7a10db3e1f783f5e7fcf32e4774bbc7758097c4dc9c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.4.0/thinkxray-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0cea069670157ce128d86d5a43dc6afca5db32fdeb1e7dbe86f0c09369fe11c7"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.4.0/thinkxray-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d2a3fb4178765d450e0cf1850796ef5695140645e21a9fa7c6d0a3d2db22f25"
    end
  end

  def install
    bin.install "thinkxray"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/thinkxray --version")
  end
end
