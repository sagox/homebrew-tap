class ReadmeVisualSkill < Formula
  desc "Zero-dependency README auditor, 6-archetype transformer, interactive diff walkthroughs, and 58-icon SVG/.drawio/TSX kit"
  homepage "https://github.com/sagox/readme-visual-skill"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.6.0/readme-visual-skill-aarch64-apple-darwin.tar.gz"
      sha256 "b8cba1764aa4389b0bcf69ad31754d3c6df8615243e4cda54ad2015408b4ff6f"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.6.0/readme-visual-skill-x86_64-apple-darwin.tar.gz"
      sha256 "46faf8eda98a40f78bd323c7ed73783ceeee6f79633117e80dec0ab32daffcf8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.6.0/readme-visual-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ba831d59011d8788685acad4ad4c181763e1db4e1230e2f0ac8a1e0bced3d22"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.6.0/readme-visual-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a80c109ff6eeabc66b72ad694648e9afb1af1507ac4f051060f2de3a6c6c4cb5"
    end
  end

  def install
    bin.install "readme-visual-skill"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/readme-visual-skill --version")
  end
end
