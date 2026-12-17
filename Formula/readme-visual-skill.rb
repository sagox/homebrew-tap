class ReadmeVisualSkill < Formula
  desc "Zero-dependency README visual auditor and dark/light SVG generator"
  homepage "https://github.com/sagox/readme-visual-skill"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.1.0/readme-visual-skill-aarch64-apple-darwin.tar.gz"
      sha256 "a134301b881082aed818d0f1a4f98841cfb529ead8c2ad68a92f6700f684c529"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.1.0/readme-visual-skill-x86_64-apple-darwin.tar.gz"
      sha256 "c6fff36935a2f23e16ee725d950b123a198445e991b778d770174887aeff911c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.1.0/readme-visual-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b06fb24c580dbc6b496ed1a58ce5bd30e314fce71b329d72d722b89552f4d376"
    else
      url "https://github.com/sagox/readme-visual-skill/releases/download/v0.1.0/readme-visual-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04f1ee3f24866a14cb91bd54a258dc916adbed954abe77ad0d553899d3624149"
    end
  end

  def install
    bin.install "readme-visual-skill"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/readme-visual-skill --version")
  end
end
