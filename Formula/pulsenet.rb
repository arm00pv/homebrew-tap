class Pulsenet < Formula
  desc "OpenAI-Compatible 1.58-bit Non-Transformer Specialist Family, ARM NEON & Static NPU/GPU ONNX"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v0.9.0/pulsenet-v0.9.0-macos-arm64.tar.gz"
    sha256 "6b0e6578c9758a3714aa5716d20ab99fc521708dc8d8e707a441dcc7e0cd5427"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.9.0/pulsenet-v0.9.0-linux-arm64.tar.gz"
      sha256 "b3e4540314b6abcf8ee4cb5533a411e9428b1bbd29cff29d1c7771556409a55c"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.9.0/pulsenet-v0.9.0-linux-x86_64.tar.gz"
      sha256 "ec98bad736db96291e455a236ccb4dc7e6072646b469287725d103aee6343905"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/pulsenet version")
  end
end