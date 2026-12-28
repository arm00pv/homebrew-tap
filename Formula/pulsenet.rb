class Pulsenet < Formula
  desc "Pure-Blood .pnet v3 -> .onnx Converter + Bi-Pulse + 5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family + Bundled AVX2/NEON pulsenet-edge --serve"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.4.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.4.0/pulsenet-v1.4.0-macos-arm64.tar.gz"
    sha256 "69ac74cbcba78b889a75ff09c33607107760bdf10eb3b514ef54550a808bb80a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.4.0/pulsenet-v1.4.0-linux-arm64.tar.gz"
      sha256 "845f4be1b72463b0b61ab9f77220c5e48e17ed68a71528fe972be049dd1e793a"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.4.0/pulsenet-v1.4.0-linux-x86_64.tar.gz"
      sha256 "c9e9df1061c963c3284575e3bf103d3fe612a34c3ac5112557dbfb24f338fbf3"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/pulsenet version")
  end
end
