class Vaultir < Formula
  desc "Zero-Dependency Neural-Priority Z-Score Hybrid (4x-Unrolled int8 + BM25, 64.22 BEIR SciFact) + Auto-Triple Temporal Graph-RAG + MRL + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.6.0/vaultir-v0.6.0-macos-arm64.tar.gz"
      sha256 "fead91f9fc39fae09aae0bb9ca4a842fbd63087387203778964a6383c58f1f12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.6.0/vaultir-v0.6.0-linux-x86_64.tar.gz"
      sha256 "9c849ecb430fafb3971da22c5c15518ca35cee340924e1739235fc02fa790cc5"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/vaultir version")
  end
end
