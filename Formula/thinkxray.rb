class Thinkxray < Formula
  desc "Zero-config local coding-agent session, token-burn & reasoning loop X-Ray"
  homepage "https://github.com/sagox/thinkxray"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.2.0/thinkxray-aarch64-apple-darwin.tar.gz"
      sha256 "8a516cdbd916d45aaeed2a429dfa35701fe354ed9996c8800f7f47adbda5a7ea"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.2.0/thinkxray-x86_64-apple-darwin.tar.gz"
      sha256 "d97fce7a0b94cf84c1ad5624a91da9ced7d9fdd2d1779fa4b62795232d9a02ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/thinkxray/releases/download/v0.2.0/thinkxray-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e43f41713922ffbdeebc81e5aceb2b2457779e628121d7782d37d5483b91290"
    else
      url "https://github.com/sagox/thinkxray/releases/download/v0.2.0/thinkxray-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68a25936ca5a327d742ed215df9d6f2279cf01d47b3a42b9fb7b3cb714f14902"
    end
  end

  def install
    bin.install "thinkxray"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/thinkxray --version")
  end
end
