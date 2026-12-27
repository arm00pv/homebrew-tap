class Pulsenet < Formula
  desc "1.58-bit Ternary Liquid-Delta State-Space (Tri-LDS) Non-Transformer AI Architecture (Native Blood)"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.1.0/pulsenet-v0.1.0-macos-arm64.tar.gz"
      sha256 "2a99a6256bddd3c7f68660623de11a1557e439aba9595ea1005df74f0a12bca1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.1.0/pulsenet-v0.1.0-linux-x86_64.tar.gz"
      sha256 "4b201f2a8819e7f3fa8a89a4274523415fb048f7fee378b29c867f906152f816"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install "libpulsenet.dylib" if File.exist?("libpulsenet.dylib")
    lib.install "libpulsenet.so" if File.exist?("libpulsenet.so")
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "pulsenet", shell_output("#{bin}/pulsenet version")
  end
end
