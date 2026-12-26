class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder + ctxir Context IR + Auto-Healing Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v1.0.0/zapd-v1.0.0-macos-arm64.tar.gz"
      sha256 "3bc53ef5cf3d8ed2d6a0eec4d687ce8ab84a9874942e4406e34a79d1ac26c8fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v1.0.0/zapd-v1.0.0-linux-x86_64.tar.gz"
      sha256 "3e72cc219afbbf7968b1e925db30a9a5d01794511bc4d4442c228ed7d3a3c40d"
    end
  end

  def install
    bin.install "zapd"
    lib.install "libzapd.dylib" if OS.mac? && File.exist?("libzapd.dylib")
    lib.install "libzapd.so" if OS.linux? && File.exist?("libzapd.so")
    include.install "zapd.h" if File.exist?("zapd.h")
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/zapd version")
  end
end