class Nyaaminal < Formula
  desc "Animated anime terminal companion for IINA and mpv"
  homepage "https://github.com/lucentxo/Nyaaminal"
  license "GPL-3.0-or-later"

  on_macos do
    url "https://github.com/lucentxo/Nyaaminal/releases/download/v0.4.0/nyaaminal-macos-universal.tar.gz"
    sha256 "e130a2ecc62a2b13c7d169aaa45d3f9efb3e660297710bf2dd7a2d386c1af7d8"
  end

  on_linux do
    on_intel do
      url "https://github.com/lucentxo/Nyaaminal/releases/download/v0.4.0/nyaaminal-linux-x86_64.tar.gz"
      sha256 "1364bdaa3a9301a3d8c7ba6f9a18d4cdb5543c85ce21b4d73ece3d8aae2a4d98"
    end
    on_arm do
      url "https://github.com/lucentxo/Nyaaminal/releases/download/v0.4.0/nyaaminal-linux-aarch64.tar.gz"
      sha256 "20f1657d5d2bd719453784c203fee5c2c98ebd5d230e985e9cbdacdcce7b167a"
    end
  end

  def install
    bin.install "nyaaminal"
  end

  def caveats
    if OS.mac?
      <<~EOS
        Nyaaminal plays episodes in IINA, or in mpv if IINA is missing. To install IINA:
          brew install --cask iina
      EOS
    else
      <<~EOS
        Nyaaminal plays episodes in mpv. If it is not installed yet, use your
        distribution's package or:
          brew install mpv
      EOS
    end
  end

  test do
    assert_match "Nyaaminal", shell_output("#{bin}/nyaaminal --help")
  end
end
