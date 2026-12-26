class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder + ctxir Context IR + Auto-Healing Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v1.1.0/zapd-v1.1.0-macos-arm64.tar.gz"
      sha256 "c6bda5f4c016688aeb7a16a259777b62e670a2ed2a07103ba0bb031bba906f8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v1.1.0/zapd-v1.1.0-linux-x86_64.tar.gz"
      sha256 "f605e782da51f513e7bfc72b76e0b865855d55c2e14d3450798a520056e5592b"
    end
  end

  def install
    bin.install "zapd"
    lib.install "libzapd.dylib" if OS.mac? && File.exist?("libzapd.dylib")
    lib.install "libzapd.so" if OS.linux? && File.exist?("libzapd.so")
    include.install "zapd.h" if File.exist?("zapd.h")
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/zapd version")
  end
end