class Vaultir < Formula
  desc "Zero-Dependency Hybrid Vector (int8) + BM25 + Typed Temporal Graph-RAG Memory Engine + MCP Server (Native Blood)"
  homepage "https://github.com/arm00pv/vaultir"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.3.0/vaultir-v0.3.0-macos-arm64.tar.gz"
      sha256 "7479c9ae1d2d4023e2f41bf91b9d1abd53740f6aa0cfc76ec24e983565458a46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/vaultir/releases/download/v0.3.0/vaultir-v0.3.0-linux-x86_64.tar.gz"
      sha256 "37ab03883b1435b3b22d545ec3f9869605a44f146db21622772b5a849c2faaf1"
    end
  end

  def install
    bin.install "vaultir"
    lib.install "libvaultir.dylib" if OS.mac? && File.exist?("libvaultir.dylib")
    lib.install "libvaultir.so" if OS.linux? && File.exist?("libvaultir.so")
    include.install "vaultir.h" if File.exist?("vaultir.h")
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/vaultir version")
  end
end