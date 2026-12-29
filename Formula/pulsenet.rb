class Pulsenet < Formula
  desc "Pure-Blood .pnet v3 -> .onnx Converter + Bi-Pulse + 5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family + Bundled AVX2/NEON pulsenet-edge --serve"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.6.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.0/pulsenet-v1.6.0-macos-arm64.tar.gz"
    sha256 "44cfdad976a58d1819c4585fa8afc7da56fe708d055ba68d86b2b9eec233d4c7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.0/pulsenet-v1.6.0-linux-arm64.tar.gz"
      sha256 "3e89350cf859897bfc96726d964210e3e0453e580c64f82b079a8487b0f14d3d"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.0/pulsenet-v1.6.0-linux-x86_64.tar.gz"
      sha256 "41c1a4efda45c8e324407616cb39cd8e2b8a13237106765aec91642730f54ae8"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/pulsenet version")
  end
end
