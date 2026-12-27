class Pulsenet < Formula
  desc "5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family + Bundled AVX2/NEON pulsenet-edge --serve Accelerator"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.2.1/pulsenet-v1.2.1-macos-arm64.tar.gz"
    sha256 "2320e8cef89059f3923d85448a2b2333cb6b6ef40edca09114957514b468509d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.2.1/pulsenet-v1.2.1-linux-arm64.tar.gz"
      sha256 "2167ce36267e9b497c583391ec666700f5a330c2ba3769d0dd39efa4192c34a4"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.2.1/pulsenet-v1.2.1-linux-x86_64.tar.gz"
      sha256 "8756c30877f97b34043cca31d199235982330db0b17bea00fc5512b0c3e2793a"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.2.1", shell_output("#{bin}/pulsenet version")
  end
end
