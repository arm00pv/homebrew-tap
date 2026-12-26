class Zapd < Formula
  desc "Universal, training-agnostic, 100% lossless block-parallel speculative decoder + ctxir 5-Strata Context IR (Native Blood)"
  homepage "https://github.com/arm00pv/zapd"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/zapd/releases/download/v0.3.0/zapd-v0.3.0-macos-arm64.tar.gz"
      sha256 "5a0cd80979d93d1f56cf221eb8a7a595ddd1ad5704229f61f30a88bc2c4943dc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/zapd/releases/download/v0.3.0/zapd-v0.3.0-linux-x86_64.tar.gz"
      sha256 "030da81a2e4b2300605212e3cfb34db8b297b9059f27adbbbb5a7a1b1c0e876e"
    end
  end

  def install
    bin.install "zapd"
    include.install "zapd.h"
    lib.install "libzapd.dylib" if OS.mac?
    lib.install "libzapd.so" if OS.linux?
  end

  test do
    assert_match "zapd 0.3.0", shell_output("#{bin}/zapd version")
  end
end
