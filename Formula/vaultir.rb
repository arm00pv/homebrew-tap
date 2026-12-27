class Vaultir < Formula
  desc "Zero-Dependency Hybrid Vector (int8) + BM25 + Temporal Episodic Memory Engine + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.2.0/vaultir-v0.2.0-macos-arm64.tar.gz"
      sha256 "afc21ff106f023542f4469f5fb4f4b04b6287686a9eadc3dd3b49b46d843d359"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.2.0/vaultir-v0.2.0-linux-x86_64.tar.gz"
      sha256 "611b599862e8b39233cfff38cafd1b73ed91db8a07813d9ea2f1ef1bc0e2552c"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/vaultir version")
  end
end