class Pulsenet < Formula
  desc "BloodTok Subword BPE + Hybrid 1.58-bit Liquid-Delta AI, Learned FSQ Codecs & Persistent .pstate"
  homepage "https://github.com/arm00pv/pulsenet"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v0.7.0/pulsenet-v0.7.0-macos-arm64.tar.gz"
    sha256 "fe21576f902a378ad60962cbcbef3359d4447362be24e17bfbbf5367387cde47"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.7.0/pulsenet-v0.7.0-linux-arm64.tar.gz"
      sha256 "24c8a3bbb934b5aedbcccb294425637b1fd08c15769a9ca894c9a734cb9ea2f3"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v0.7.0/pulsenet-v0.7.0-linux-x86_64.tar.gz"
      sha256 "164576d50517d00022a313ae88976466c4a46df21d55ecbb03099962b56870bd"
    end
  end

  def install
    bin.install "pulsenet"
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/pulsenet version")
  end
end