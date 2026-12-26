class Zapd < Formula
  desc "Universal, training-agnostic, 100% lossless block-parallel speculative decoder + ctxir 5-Strata Context IR (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v0.6.0/zapd-v0.6.0-macos-arm64.tar.gz"
      sha256 "1e7191a2a843ba82ed2315d6a4fbd4fedf34a42bea6d9fad9fee63f446118747"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v0.6.0/zapd-v0.6.0-linux-x86_64.tar.gz"
      sha256 "ea7dd3e6599929e9137f40744126a3acbaea5b597674076557b66a7a81f947f9"
    end
  end

  def install
    bin.install "zapd"
    include.install "zapd.h"
    lib.install "libzapd.dylib" if OS.mac?
    lib.install "libzapd.so" if OS.linux?
  end

  test do
    assert_match "zapd 0.6.0", shell_output("#{bin}/zapd version")
  end
end
