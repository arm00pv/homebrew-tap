class Zapd < Formula
  desc "Universal, training-agnostic, 100% lossless block-parallel speculative decoder + ctxir 5-Strata Context IR (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v0.4.0/zapd-v0.4.0-macos-arm64.tar.gz"
      sha256 "7105cfebbaaf4962c308d2b6b18eb54c8fa37664a6e545d80ea14e752d76e003"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v0.4.0/zapd-v0.4.0-linux-x86_64.tar.gz"
      sha256 "e0f46e72710a81a3b82bb534d7aefd5049c9f6731a0ed528e539dbea476582b9"
    end
  end

  def install
    bin.install "zapd"
    include.install "zapd.h"
    lib.install "libzapd.dylib" if OS.mac?
    lib.install "libzapd.so" if OS.linux?
  end

  test do
    assert_match "zapd 0.4.0", shell_output("#{bin}/zapd version")
  end
end
