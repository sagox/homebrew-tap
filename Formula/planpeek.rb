class Planpeek < Formula
  desc "Offline SQL migration auditor, EXPLAIN ANALYZE flamegraph, plan diff, and MCP 2.x"
  homepage "https://github.com/sagox/planpeek"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.2.1/planpeek-aarch64-apple-darwin.tar.gz"
      sha256 "8699a6f56d020018d172ed7bd3577e9034f72aefcbc9dc29b5af3704c2078c26"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.2.1/planpeek-x86_64-apple-darwin.tar.gz"
      sha256 "39822a69b3f63fbd5a6a035c69cc39f9518c8a9177664edc80f91e7d236a8438"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.2.1/planpeek-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0096305e7476f1a524809912c98c64a6a6307fcab6ec8b1f385ab92a7febbbb6"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.2.1/planpeek-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f8e0d92da5e08ac5da401e0b24fe08f4ea41a18c06dba114873d6ff24e1cab8"
    end
  end

  def install
    bin.install "planpeek"
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/planpeek --version")
  end
end
