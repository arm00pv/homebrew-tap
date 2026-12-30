class Pulsenet < Formula
  desc "PulseNet: Bi-Head Tri-LDS v4 + Pure-Blood depth-expand (L->2L) + ONNX Scan + Batched Array MRL Embeddings + Vocab Transfer + O(1) BPE AVX2/NEON pulsenet-edge"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.7.3"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.3/pulsenet-v1.7.3-macos-arm64.tar.gz"
    sha256 "f6169a33af66b0fcd47b70b92e7af06aa628f28b97dfc8e6741cd2fc31ea0bdd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.3/pulsenet-v1.7.3-linux-arm64.tar.gz"
      sha256 "4285bd096b5b01bfde1a8e4b1ec4bd290e694fe99670f208479504fb5407645b"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.3/pulsenet-v1.7.3-linux-x86_64.tar.gz"
      sha256 "fbd55109c6769d657d4e1a2c6b4a2587db4b7dba540ae5b6c0ac92e7735c4865"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.7.3", shell_output("#{bin}/pulsenet version")
  end
end
