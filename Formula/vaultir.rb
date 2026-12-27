class Vaultir < Formula
  desc "Zero-Dependency Score-Calibrated Hybrid Vector (4x-Unrolled int8) + BM25 + Auto-Triple Temporal Graph-RAG + MRL + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.5.0/vaultir-v0.5.0-macos-arm64.tar.gz"
      sha256 "a8cbe97b05b7f41193e081b1ed7b26c9bcd303b6e0dcc77dc04fcf46e1d8d852"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.5.0/vaultir-v0.5.0-linux-x86_64.tar.gz"
      sha256 "3392fe1b1a3518d4a90a47ea61b0665446ff424c09ff001fe665d061b6b1c9da"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/vaultir version")
  end
end
