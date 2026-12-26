class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder + ctxir Context IR + Auto-Healing Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v0.9.0/zapd-v0.9.0-macos-arm64.tar.gz"
      sha256 "82201cfa352cbd37940fd88b100641319e2596b68bdc0942b7d70b097e092b3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v0.9.0/zapd-v0.9.0-linux-x86_64.tar.gz"
      sha256 "bd70e748d5fb915c0c722a8749a6317c8c4ea7344ec9ab96a5cdeb468acada9e"
    end
  end

  def install
    bin.install "zapd"
    lib.install "libzapd.dylib" if OS.mac? && File.exist?("libzapd.dylib")
    lib.install "libzapd.so" if OS.linux? && File.exist?("libzapd.so")
    include.install "zapd.h" if File.exist?("zapd.h")
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/zapd version")
  end
end