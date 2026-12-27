class Vaultir < Formula
  desc "Zero-Dependency Hybrid Vector (4x-Unrolled int8) + BM25 + Auto-Triple Temporal Graph-RAG + MRL Client + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.4.0/vaultir-v0.4.0-macos-arm64.tar.gz"
      sha256 "6ed3a3e4c5e06e5a1cb5295f9772a967851a885e88e4397a20f699cff86b61b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.4.0/vaultir-v0.4.0-linux-x86_64.tar.gz"
      sha256 "38eb3f82e30d95f3c864d192b80353229dc3a6058d8347229fd54f568aea2f12"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/vaultir version")
  end
end
