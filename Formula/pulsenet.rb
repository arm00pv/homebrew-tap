class Pulsenet < Formula
  desc "Pure-Blood .pnet v3 -> .onnx Converter + Bi-Pulse + 5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family + Bundled AVX2/NEON pulsenet-edge --serve"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.5.0/pulsenet-v1.5.0-macos-arm64.tar.gz"
    sha256 "3638b86296cb54a797d0f006acba20eb4e601569f31d74fc071546c6064b9583"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.5.0/pulsenet-v1.5.0-linux-arm64.tar.gz"
      sha256 "130c6a5c38ab17db5214a6a0526cf8a01c42bc49f1ad7e1314af941f27e145a6"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.5.0/pulsenet-v1.5.0-linux-x86_64.tar.gz"
      sha256 "9711064a83db2f77f0e319d107b98b747f0cf2fa22f51a033c8aace009c56718"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.5.0", shell_output("#{bin}/pulsenet version")
  end
end
