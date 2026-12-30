class Pulsenet < Formula
  desc "PulseNet: Bi-Head Tri-LDS v4 + Full-Sequence ONNX Scan + Batched Array MRL Embeddings + Vocab Transfer + O(1) BPE AVX2/NEON pulsenet-edge"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.7.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.2/pulsenet-v1.7.2-macos-arm64.tar.gz"
    sha256 "978f96ea5ba396609a0643b011555e93691333578b67909b6afc4f60dfec907d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.2/pulsenet-v1.7.2-linux-arm64.tar.gz"
      sha256 "e4d291f135dcadfd168ecabc6b361bbd2347ffbd141da829a742a226048bf886"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.2/pulsenet-v1.7.2-linux-x86_64.tar.gz"
      sha256 "9eec0b757ac512912d1310c4077ff4bb29d3a31d862892d2daee02fa6e2e2302"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.7.2", shell_output("#{bin}/pulsenet version")
  end
end
