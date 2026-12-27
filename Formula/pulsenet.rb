class Pulsenet < Formula
  desc "5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family (Dual-GPU BEIR MRL /v1/embeddings + Win32/NEON --serve Edge)"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.2.0/pulsenet-v1.2.0-macos-arm64.tar.gz"
    sha256 "14b3ee7a95b423ef63330ca410b1505c1bb82dd9026112101c743c72f8e269ac"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.2.0/pulsenet-v1.2.0-linux-arm64.tar.gz"
      sha256 "a8a831385fb82dacf798f802adcf4c3c08cf5d3543fd754ed419ac0278da4b47"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.2.0/pulsenet-v1.2.0-linux-x86_64.tar.gz"
      sha256 "35f2eccbd9c99fa0d187350b0dcaa0f3a4edacf0e2a222ae151cfcb0233d0ad8"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/pulsenet version")
  end
end
