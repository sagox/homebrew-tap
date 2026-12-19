class SlideDeckSkill < Formula
  desc "Zero-dependency Markdown slide deck compiler, 12-theme HTML/PDF generator & auditor"
  homepage "https://github.com/sagox/slide-deck-skill"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/slide-deck-skill/releases/download/v0.1.0/slide-deck-skill-aarch64-apple-darwin.tar.gz"
      sha256 "5f20bbd3ac30d4d754392f510c6b8d3bec14bd52f21ec5d9be52b0ee2ef0b834"
    else
      url "https://github.com/sagox/slide-deck-skill/releases/download/v0.1.0/slide-deck-skill-x86_64-apple-darwin.tar.gz"
      sha256 "abc50f2dd5bf3fbddb23f9ed4baf63e116c0a9a410ca1b560d3d715ebcdc08a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sagox/slide-deck-skill/releases/download/v0.1.0/slide-deck-skill-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "073ea04041a2b78480a5e7ce52e9d435214a2f75f3ce14f4bea73e469e7e804a"
    else
      url "https://github.com/sagox/slide-deck-skill/releases/download/v0.1.0/slide-deck-skill-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "905c531bf3315bed123adcde8d06614a642fd98f4667c8568ed350248eff62ab"
    end
  end

  def install
    bin.install "slide-deck-skill"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/slide-deck-skill --version")
  end
end
