class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder + 5-Pillar BloodStack Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "1.7.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/zapd/releases/download/v1.7.0/zapd-v1.7.0-macos-arm64.tar.gz"
    sha256 "32049e54af7b4b200ff47fab482f14ecc1a3c9677d9a0057676acdc0c10cce9c"
  end

  on_linux do
    url "https://github.com/arm00pv/zapd/releases/download/v1.7.0/zapd-v1.7.0-linux-x86_64.tar.gz"
    sha256 "9347e5f3adf808f175339cc6f57691e0dc7eb557872a3627ac1af60f28bf8cf4"
  end

  def install
    bin.install "zapd"
    lib.install Dir["libzapd.*"] unless Dir["libzapd.*"].empty?
    include.install "zapd.h" if File.exist?("zapd.h")
  end

  test do
    assert_match "1.7.0", shell_output("#{bin}/zapd version")
  end
end