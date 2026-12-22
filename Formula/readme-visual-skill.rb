class ReadmeVisualSkill < Formula
  desc "Zero-dependency README visual auditor, 6-archetype transformer, and dark/light SVG kit"
  homepage "https://github.com/sagox/readme-visual-skill"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.2.0/readme-visual-skill-aarch64-apple-darwin.tar.gz"
      sha256 "295f4fa482178dd9e6eea21273b370e7d2522a23de73d93698e8e8936671eb8f"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.2.0/readme-visual-skill-x86_64-apple-darwin.tar.gz"
      sha256 "38196b8ebaa6ce58688ad05b89f13e6ef22421c0de6d1953cdef021ebcf059ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.2.0/readme-visual-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3253471d9e4b95fd740a299378d8863fee062992d4cbfb45252e39d0f32bea74"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.2.0/readme-visual-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2a33b4a9d57dc9660663daa462d3580c0c55b2a4fa0f394ee974c48a69efe70"
    end
  end

  def install
    bin.install "readme-visual-skill"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/readme-visual-skill --version")
  end
end
