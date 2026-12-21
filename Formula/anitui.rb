class Anitui < Formula
  desc "Animated anime terminal companion for IINA"
  homepage "https://github.com/lucentxo/AniTUI"
  url "https://github.com/lucentxo/AniTUI/releases/download/v0.2.0/anitui-macos-universal.tar.gz"
  sha256 "673b08f43873f7166c60f0a505b436a6663eb76001e0dc3300eeecb5d847c16f"
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    bin.install "anitui"
  end

  def caveats
    <<~EOS
      AniTUI plays episodes in IINA. If it is not installed yet:
        brew install --cask iina
    EOS
  end

  test do
    assert_match "AniTUI", shell_output("#{bin}/anitui --help")
  end
end
