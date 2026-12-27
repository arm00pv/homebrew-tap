class Bloodtok < Formula
  desc "Zero-Dependency Formally Verified Byte-Level BPE Tokenizer, Trainer & Tiktoken Loader (Native Blood)"
  homepage "https://github.com/arm00pv/bloodtok"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/bloodtok/releases/download/v0.1.0/bloodtok-v0.1.0-macos-arm64.tar.gz"
      sha256 "e28f71216d03f277235473e8f086efe7d0eb647f8591b294da2aeedad26773b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/bloodtok/releases/download/v0.1.0/bloodtok-v0.1.0-linux-x86_64.tar.gz"
      sha256 "a2420891823e0fda28457c513299d6ceecd5009745cae5276cdb685b401f49aa"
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
