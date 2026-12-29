class ReadmeVisualSkill < Formula
  desc "Zero-dependency README auditor, 6-archetype transformer, interactive diff walkthroughs, and 54-icon SVG/.drawio kit"
  homepage "https://github.com/sagox/readme-visual-skill"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.5.0/readme-visual-skill-aarch64-apple-darwin.tar.gz"
      sha256 "0abbd297d3af954c970cc68f82ddb8c97d3d8af4afd226c692120bd177317d21"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.5.0/readme-visual-skill-x86_64-apple-darwin.tar.gz"
      sha256 "a8e4b3e9d5cabd90b4c8cd792529b43a5ee3e9deaf54f02aad2a388861459af5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.5.0/readme-visual-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ceca768c1f13167370faf7c87f4a39e32b5fb74561b63937d98dd1effab5af11"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.5.0/readme-visual-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "afd58ace23541ae73df06e65024da68e63e6b388cb4a37ccf41e72e3821e2815"
    end
  end

  def install
    bin.install "readme-visual-skill"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/readme-visual-skill --version")
  end
end
