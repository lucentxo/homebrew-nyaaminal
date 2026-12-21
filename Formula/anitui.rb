class Anitui < Formula
  desc "Animated anime terminal companion for IINA"
  homepage "https://github.com/lucentxo/AniTUI"
  url "https://github.com/lucentxo/AniTUI/releases/download/v0.2.0/anitui-macos-universal.tar.gz"
  sha256 "cece8faa12fab1ad8ae04aa6806443f0ecf5195235bb5312f0adc6f6a08028e6"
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
