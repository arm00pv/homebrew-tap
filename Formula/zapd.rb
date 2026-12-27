class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder, ctxir 5-Strata Compiler & VaultIR Auto-RAG Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "1.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v1.5.0/zapd-v1.5.0-macos-arm64.tar.gz"
      sha256 "6464ef38a78ee1a6c53c0c035a58747135f5e023220f7e4750fec4cab9ef074e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v1.5.0/zapd-v1.5.0-linux-x86_64.tar.gz"
      sha256 "47c2a92dd196862e082afd1ab05e4db4b5e89637aa276a107a129b480dec9d2e"
    end
  end

  def install
    bin.install "zapd"
    lib.install "libzapd.dylib" if File.exist?("libzapd.dylib")
    lib.install "libzapd.so" if File.exist?("libzapd.so")
    include.install "zapd.h" if File.exist?("zapd.h")
  end

  test do
    assert_match "zapd", shell_output("#{bin}/zapd version")
  end
end
