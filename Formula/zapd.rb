class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder + ctxir Context IR + Auto-Healing Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v1.2.0/zapd-v1.2.0-macos-arm64.tar.gz"
      sha256 "5e91b243b8d093e1b33a88ced3b4f3409347e8782bd1c5d412833848ff905515"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v1.2.0/zapd-v1.2.0-linux-x86_64.tar.gz"
      sha256 "1522e53537dc63ef8f0eb6555ec4c26bc1ad3cd9a7e4f67e24d7fae36f7f5b0f"
    end
  end

  def install
    bin.install "zapd"
    lib.install "libzapd.dylib" if OS.mac? && File.exist?("libzapd.dylib")
    lib.install "libzapd.so" if OS.linux? && File.exist?("libzapd.so")
    include.install "zapd.h" if File.exist?("zapd.h")
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/zapd version")
  end
end