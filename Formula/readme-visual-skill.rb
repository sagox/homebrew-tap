class ReadmeVisualSkill < Formula
  desc "Zero-dependency README auditor, 6-archetype transformer, and 48-icon dark/light SVG kit"
  homepage "https://github.com/sagox/readme-visual-skill"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.4.0/readme-visual-skill-aarch64-apple-darwin.tar.gz"
      sha256 "464ee17d1c689dde7c36398d64dabca991f7c813c3d33aa2171cee95464ce796"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.4.0/readme-visual-skill-x86_64-apple-darwin.tar.gz"
      sha256 "c31b3ca20cdd7d3d94b6f0523dabfc95bd2bec230beb85362388e52cdd211319"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.4.0/readme-visual-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c79c2c4383101872f5bc23d2e55bb54887c5ed3cf09c8241383eddbb911edc6f"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.4.0/readme-visual-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f1c14346a7f24fd43675283fe210a046e09680624700cb40938379e04474ef9"
    end
  end

  def install
    bin.install "readme-visual-skill"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/readme-visual-skill --version")
  end
end
