class Pulsenet < Formula
  desc "Pure-Blood .pnet v3 -> .onnx Converter + Bi-Pulse + 5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family + Bundled AVX2/NEON pulsenet-edge --serve"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.6.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.1/pulsenet-v1.6.1-macos-arm64.tar.gz"
    sha256 "e017160165732cedfbdb802d563d16aae19a9322483651001d895086ec1e97f3"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.1/pulsenet-v1.6.1-linux-arm64.tar.gz"
      sha256 "728be50fe3d6fabe7458c01c7a39029aaee5ea7c5d048ec7f32cd3e77f0f2303"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.6.1/pulsenet-v1.6.1-linux-x86_64.tar.gz"
      sha256 "6605bcc93f8e3e331528b16e218bdf37f9a9635cc77c59d7575d63774ae1ab15"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.6.1", shell_output("#{bin}/pulsenet version")
  end
end
