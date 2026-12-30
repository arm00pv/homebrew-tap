class Vaultir < Formula
  desc "Zero-Dependency Neural-Priority Z-Score Hybrid (4x-Unrolled int8 + BM25) + 16-Chunk Batched MRL Indexer + Auto-Triple Temporal Graph-RAG + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.6.1/vaultir-v0.6.1-macos-arm64.tar.gz"
      sha256 "d0bee2a0a3b20ddfb00a179072581f7699ccabd440650aa83de89311f0cfa75d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.6.1/vaultir-v0.6.1-linux-x86_64.tar.gz"
      sha256 "9d4f476aabf57d5244bfcdc6bad8f476c602e85ed65456f6d950dd17d4dcde7d"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.6.1", shell_output("#{bin}/vaultir version")
  end
end
