class ReadmeVisualSkill < Formula
  desc "Zero-dependency README visual auditor, 6-archetype transformer, and dark/light SVG kit"
  homepage "https://github.com/sagox/readme-visual-skill"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.3.0/readme-visual-skill-aarch64-apple-darwin.tar.gz"
      sha256 "2a93d88a14ca5957f37ce790aa5edd2a1acbb8d693277acfdb3c1dd176efbcc6"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.3.0/readme-visual-skill-x86_64-apple-darwin.tar.gz"
      sha256 "597c7207706120df26d73baefb5786fcd361a4b37620f834ebe85fed31dd0102"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.3.0/readme-visual-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36c8f538822bb04bb327170dbaeaf350c8ec99b1226b7a2a2850c0062a250b6b"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.3.0/readme-visual-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5095e57a8e0af9b0fb2ca19c2f0ba2b82e048cd299c3e98f62f2155840e5f77"
    end
  end

  def install
    bin.install "readme-visual-skill"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/readme-visual-skill --version")
  end
end
