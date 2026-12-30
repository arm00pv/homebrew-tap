class Vaultir < Formula
  desc "Zero-Dependency Neural-Priority Z-Score Hybrid (4x-Unrolled int8 + BM25) + Configurable Batched MRL Indexer + Auto-Triple Temporal Graph-RAG + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.6.2/vaultir-v0.6.2-macos-arm64.tar.gz"
      sha256 "b9df295556258b74a7eedbc5323c19a568284c239172a5a559333ee5216a5665"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.6.2/vaultir-v0.6.2-linux-x86_64.tar.gz"
      sha256 "bcf4e42c7d6fa8c669f2c927e9ddfee087f2be325370043e6381bfd9b5fc79df"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.6.2", shell_output("#{bin}/vaultir version")
  end
end
