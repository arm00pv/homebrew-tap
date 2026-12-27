class Pulsenet < Formula
  desc "Multimodal 1.58-bit Ternary Liquid-Delta Non-Transformer AI Architecture & Native Blood FSQ Codecs"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v0.4.0/pulsenet-v0.4.0-macos-arm64.tar.gz"
    sha256 "2c1e768e99c9614f1b0eb292b17b205142338a63ebe4a49c1f8af96b82c50b79"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.4.0/pulsenet-v0.4.0-linux-arm64.tar.gz"
      sha256 "d1e48553d562fe85556e2d3fbd272538e8468ab2bad920302322b51df2811f10"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.4.0/pulsenet-v0.4.0-linux-x86_64.tar.gz"
      sha256 "2dc323ba40aff5a7fc7a51a43685207eebfca67485ae2bf8d3db5adcf89da684"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/pulsenet version")
  end
end