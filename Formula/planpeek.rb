class Planpeek < Formula
  desc "Zero-upload SQL EXPLAIN ANALYZE flamegraph, plan diff, and CREATE INDEX advisor"
  homepage "https://github.com/sagox/planpeek"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.1.1/planpeek-aarch64-apple-darwin.tar.gz"
      sha256 "6a28bd95a1a619f1ab0fc989ebe9dbe84f0a8d0a452ab1fb2a932c20a8f19901"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.1.1/planpeek-x86_64-apple-darwin.tar.gz"
      sha256 "3fefb01f318e038f7d753337426818f19e13be30751d3928ed00188c97481087"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/planpeek/releases/download/v0.1.1/planpeek-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb979102c063d505cf8e09dcc6c643abab23e07a3f51f96286a60ccfdbb46a3d"
    else
      url "https://github.com/sagox/planpeek/releases/download/v0.1.1/planpeek-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d52bb2a252051ee93bd32c12e6e75b67545b19a53bfcf1e8485a9358cb74e4e"
    end
  end

  def install
    bin.install "planpeek"
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/planpeek --version")
  end
end
