class Nyaaminal < Formula
  desc "Animated anime terminal companion for IINA"
  homepage "https://github.com/lucentxo/Nyaaminal"
  url "https://github.com/lucentxo/Nyaaminal/releases/download/v0.3.0/nyaaminal-macos-universal.tar.gz"
  sha256 "ead7548527cf2f76a2665a8951f80a9a72cad4720123c9f2eb2ee888d1a792f6"
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    bin.install "nyaaminal"
  end

  def caveats
    <<~EOS
      Nyaaminal plays episodes in IINA. If it is not installed yet:
        brew install --cask iina
    EOS
  end

  test do
    assert_match "Nyaaminal", shell_output("#{bin}/nyaaminal --help")
  end
end
