class Zapd < Formula
  desc "Universal Block-Parallel Speculative Decoder, ctxir 5-Strata Compiler & Guarded VaultIR+CageMCP Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "1.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v1.5.2/zapd-v1.5.2-macos-arm64.tar.gz"
      sha256 "b24fe36d173ea9e26083b112932cd330e9627d9e432c0cd3f4016e70e85e89cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v1.5.2/zapd-v1.5.2-linux-x86_64.tar.gz"
      sha256 "18f4fab6733d4af5637afb2a8103dc4df435c18339427e298097b2813f8126b1"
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

