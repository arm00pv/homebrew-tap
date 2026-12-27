class Pulsenet < Formula
  desc "OpenAI-Compatible 1.58-bit Non-Transformer Specialist Family (/v1/chat/completions + /v1/embeddings + 8-Band Spectral FSQ)"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.0.0/pulsenet-v1.0.0-macos-arm64.tar.gz"
    sha256 "f9bd03bb7a25372c2b86471eeaca3dfd6b8ab1b4566f0d1ec644e02774d81fdf"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.0.0/pulsenet-v1.0.0-linux-arm64.tar.gz"
      sha256 "945c306a77757690698cf6545ecad71c64bc01f6becfa3379becf4cb5d03c8ab"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.0.0/pulsenet-v1.0.0-linux-x86_64.tar.gz"
      sha256 "6d4241abb441c278c011351784ff14d94ca56d52f5ad5ba34cd66e508765ca3d"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/pulsenet version")
  end
end