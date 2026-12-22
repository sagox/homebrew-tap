class Planpeek < Formula
  desc "Offline SQL migration auditor, EXPLAIN ANALYZE flamegraph, plan diff, and MCP 2.x"
  homepage "https://github.com/sagox/planpeek"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.2.0/planpeek-aarch64-apple-darwin.tar.gz"
      sha256 "edd59d27deb99b5bd261c0abd090039dbebbb2ba36f1d69e5aaf576668c43f23"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.2.0/planpeek-x86_64-apple-darwin.tar.gz"
      sha256 "7bac29d9efb123b039eca58e34591b9368f1c4296d1c0d04a17adda24555a1d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.2.0/planpeek-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2cb3d1de97beb3e9fbbf65db447431a1651c502c291fed9f7068af241cd320c"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.2.0/planpeek-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c09c9d23669577625f62401e84de28c084aaf1391982f6574b472d1765e155b"
    end
  end

  def install
    bin.install "planpeek"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/planpeek --version")
  end
end
