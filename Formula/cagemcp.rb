class Cagemcp < Formula
  desc "Capability-Verified MCP Tool Firewall, Zero-Regex Secret Redactor & BLAKE3 .b3log Audit Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/cagemcp"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/cagemcp/releases/download/v0.2.0/cagemcp-v0.2.0-macos-arm64.tar.gz"
      sha256 "1d451844ebb88b7ce95105a2b6667febef2edf662858fd08b7da35ce86b8fda3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/cagemcp/releases/download/v0.2.0/cagemcp-v0.2.0-linux-x86_64.tar.gz"
      sha256 "ba19290fecdd07b0aeb22d7ae244c0ee2bb49591801bdb268f6f0d3c0ef2e701"
    end
  end

  def install
    bin.install "cagemcp"
    lib.install "libcagemcp.dylib" if File.exist?("libcagemcp.dylib")
    lib.install "libcagemcp.so" if File.exist?("libcagemcp.so")
    include.install "cagemcp.h" if File.exist?("cagemcp.h")
  end

  test do
    assert_match "cagemcp", shell_output("#{bin}/cagemcp version")
  end
end

