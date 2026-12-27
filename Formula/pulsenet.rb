class Pulsenet < Formula
  desc "Bi-Pulse Bidirectional + 5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family + Bundled AVX2/NEON pulsenet-edge --serve"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.3.0/pulsenet-v1.3.0-macos-arm64.tar.gz"
    sha256 "ecdab75b593ca08b6de8c0d2dfa7e163e2f683e98143634255b12309cf8a309e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.3.0/pulsenet-v1.3.0-linux-arm64.tar.gz"
      sha256 "c3c85662da0f5c68c4afabef5556270ec8016edb9eb6c981a9e27e120948cd6d"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.3.0/pulsenet-v1.3.0-linux-x86_64.tar.gz"
      sha256 "0f2866c44a3acece7bc79c26e54c14d6d860fb642738b301224c7a324ffd02b8"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.3.0", shell_output("#{bin}/pulsenet version")
  end
end
