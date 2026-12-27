class Pulsenet < Formula
  desc "Hybrid 1.58-bit Liquid-Delta AI, Learned Neural FSQ Codecs & Persistent .pstate Online Memory"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v0.6.0/pulsenet-v0.6.0-macos-arm64.tar.gz"
    sha256 "3519f16d21f228d5030b0c60e8c2a9f69df43a2edb714c52ff464fe3862e137b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.6.0/pulsenet-v0.6.0-linux-arm64.tar.gz"
      sha256 "e3444226e5a2c3a93f85fc938fd03bb3a88d8558fef583c9ad46b243c2534e09"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.6.0/pulsenet-v0.6.0-linux-x86_64.tar.gz"
      sha256 "295c6b6f62bc1f1b237bf0f8308d8064a43f26b26024476fc179687a6166b292"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/pulsenet version")
  end
end