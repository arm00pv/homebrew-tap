class Pulsenet < Formula
  desc "Multi-Head 1.58-bit Ternary Liquid-Delta State-Space (Tri-LDS v2) Non-Transformer AI (Native Blood)"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.2.0/pulsenet-v0.2.0-macos-arm64.tar.gz"
      sha256 "19de8dbbf2ec1a3a8b861a6746e71829c4b6d35e49b7ee3101df8788cfc45b35"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.2.0/pulsenet-v0.2.0-linux-x86_64.tar.gz"
      sha256 "7b94c236a6f65c2d8c59d19f7f66f8bb3f70d987a09fb434011a17bad91d8c69"
    end
    on_arm do
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.2.0/pulsenet-v0.2.0-linux-arm64.tar.gz"
      sha256 "478227ccf95cf9d3e533d10e7d600d402a01c86277883606da12357324c34971"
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
