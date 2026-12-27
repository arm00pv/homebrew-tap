class Pulsenet < Formula
  desc "5.5x Pure-Blood 1.58-bit Non-Transformer Specialist Family (MRL /v1/embeddings + /v1/chat/completions + Spectral FSQ)"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.1.0/pulsenet-v1.1.0-macos-arm64.tar.gz"
    sha256 "71f9416ad62f906ebfe6f4b1f015056371baf3d06d5da9261af253affd6bd9fa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.1.0/pulsenet-v1.1.0-linux-arm64.tar.gz"
      sha256 "e59884163a8593e04cddd2473901ead1935867c8cba87cdaa44c1a3bef58a86b"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.1.0/pulsenet-v1.1.0-linux-x86_64.tar.gz"
      sha256 "e6d5b804b67cb48a112f2aadfc5103a090ef3be26ff8c4780942542f74a18e45"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/pulsenet version")
  end
end