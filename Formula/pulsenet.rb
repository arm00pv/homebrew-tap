class Pulsenet < Formula
  desc "PulseNet: Bi-Head Tri-LDS v4 + Householder (-eig) + LoRA-TTT + 90/10 Mean+Max + Pure-Blood INT8 ONNX + AVX2/NEON pulsenet-edge"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.6.2"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.2/pulsenet-v1.6.2-macos-arm64.tar.gz"
    sha256 "9e35385605aeca59e48a62dd2d52945575d4c88be14681f4b2e5260f4a977f0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.2/pulsenet-v1.6.2-linux-arm64.tar.gz"
      sha256 "03f9294aabd32c8666d92e9481e659f6f2039b869d6c1daae187d80a088366f9"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.2/pulsenet-v1.6.2-linux-x86_64.tar.gz"
      sha256 "791dfcedec4cb73c6fe098af208f68137c070399566837ae2092faaa20377893"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.6.2", shell_output("#{bin}/pulsenet version")
  end
end
