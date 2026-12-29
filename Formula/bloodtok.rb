class Bloodtok < Formula
  desc "Zero-Dependency Formally Verified O(log P) Byte-Level BPE Tokenizer, 62x Faster Trainer & Tiktoken Loader (Native Blood)"
  homepage "https://github.com/arm00pv/bloodtok"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/bloodtok/releases/download/v0.3.0/bloodtok-v0.3.0-macos-arm64.tar.gz"
      sha256 "a37f95e531616d98d81c682458880a5d463f36ffa59b5c3f1577452494fca5d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/bloodtok/releases/download/v0.3.0/bloodtok-v0.3.0-linux-x86_64.tar.gz"
      sha256 "58a927e39b5750490b28c071687e636630988acedc7a16b5a908ba1681692d30"
    end
  end

  def install
    bin.install "bloodtok"
    lib.install "libbloodtok.dylib" if File.exist?("libbloodtok.dylib")
    lib.install "libbloodtok.so" if File.exist?("libbloodtok.so")
    include.install "bloodtok.h" if File.exist?("bloodtok.h")
  end

  test do
    assert_match "bloodtok", shell_output("#{bin}/bloodtok version")
  end
end
