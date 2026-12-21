class Anitui < Formula
  desc "Animated anime terminal companion for IINA"
  homepage "https://github.com/lucentxo/AniTUI"
  url "https://github.com/lucentxo/AniTUI/releases/download/v0.1.0/anitui-macos-universal.tar.gz"
  sha256 "1917f674bbc16c1c26e415ffd0f2755c20d01728a7c3bc314884f1a0ebab9d5a"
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
