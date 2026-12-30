class Pulsenet < Formula
  desc "PulseNet: Bi-Head Tri-LDS v4 + Full-Sequence ONNX Scan + Pure-Blood Vocab Transfer + Householder (-eig) + LoRA-TTT + 90/10 Mean+Max + AVX2/NEON pulsenet-edge"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.7.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.1/pulsenet-v1.7.1-macos-arm64.tar.gz"
    sha256 "8b04d44e10f4973e4e1440488297c6c1bb1cbee15973abc1f832f3ec354b41db"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.1/pulsenet-v1.7.1-linux-arm64.tar.gz"
      sha256 "8b0714520d8048dfee995caf93514220c9e39b06651dab08a3bcd5e024459e8e"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.1/pulsenet-v1.7.1-linux-x86_64.tar.gz"
      sha256 "08ff38052546b865232f0cba9041ff44c3263d98d507f0701c3ca072b8ff1d50"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.7.1", shell_output("#{bin}/pulsenet version")
  end
end
