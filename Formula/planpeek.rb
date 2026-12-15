class Planpeek < Formula
  desc "Zero-upload SQL EXPLAIN ANALYZE flamegraph, plan diff, and CREATE INDEX advisor"
  homepage "https://github.com/sagox/planpeek"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.1.0/planpeek-aarch64-apple-darwin.tar.gz"
      sha256 "c1457090a0752d7d508e7ca043770dec7641b68009417ddadad65041814c399c"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.1.0/planpeek-x86_64-apple-darwin.tar.gz"
      sha256 "f7b809ccabf913ff76d4eaac7c4a29123314d0da57ac9299a840752f81a334e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.1.0/planpeek-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "871f9d429ac67afba4bd18c0ada67d5620d5897f6fe1dfeffaf85b98a6409965"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.1.0/planpeek-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ba556b8005cbf520214900f7dd2d97d375f446b4b6ae5a9ab638db34fe68492"
    end
  end

  def install
    bin.install "planpeek"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/planpeek --version")
  end
end
