class Pulsenet < Formula
  desc "1.58-bit Non-Transformer Specialist Family (Code, Vision, Audio), ARM NEON & Static NPU/GPU ONNX"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v0.8.0/pulsenet-v0.8.0-macos-arm64.tar.gz"
    sha256 "d3b3f23fac7f4f7ae7d075fa76a3b162b938578b92737adada26c6d5e4a5becd"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.8.0/pulsenet-v0.8.0-linux-arm64.tar.gz"
      sha256 "bef4535ff4422e63eb37ab0ef21d40ee549354d558c25410d1ba8995d4d5d504"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.8.0/pulsenet-v0.8.0-linux-x86_64.tar.gz"
      sha256 "524ac399c2ccb2aaca12e1856e9b70f9816c7c126e76d85f3e4629ba492d4130"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/pulsenet version")
  end
end