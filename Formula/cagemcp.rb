class Cagemcp < Formula
  desc "Capability-Verified MCP Tool Firewall, Zero-Regex Secret Redactor & BLAKE3 Audit Proxy (Native Blood)"
  homepage "https://github.com/arm00pv/cagemcp"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arm00pv/cagemcp/releases/download/v0.1.0/cagemcp-v0.1.0-macos-arm64.tar.gz"
      sha256 "32c0067ca830eff86f7477e5ef8d4e97f42b6d2d2edc192995a76f0e291e88aa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arm00pv/cagemcp/releases/download/v0.1.0/cagemcp-v0.1.0-linux-x86_64.tar.gz"
      sha256 "28fd26c3229f44a56a7351eb0f27a6ca570971acc5714d3f392254c75c4561c6"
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
