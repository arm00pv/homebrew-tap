class Pulsenet < Formula
  desc "PulseNet: Bi-Head Tri-LDS v4 + Full-Sequence ONNX Scan + Householder (-eig) + LoRA-TTT + 90/10 Mean+Max + AVX2/NEON pulsenet-edge"
  homepage "https://github.com/arm00pv/pulsenet"
  version "1.7.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.0/pulsenet-v1.7.0-macos-arm64.tar.gz"
    sha256 "6aaa36e057e07da3f1de78f21c71c5159ff140282cf79c452c220c088c519b2f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.0/pulsenet-v1.7.0-linux-arm64.tar.gz"
      sha256 "40ab849220bc09d6b85fdf4c175adb50ee92a084833a18566a37ec0083edf4f9"
    else
      url "https://github.com/arm00pv/pulsenet/releases/download/v1.7.0/pulsenet-v1.7.0-linux-x86_64.tar.gz"
      sha256 "d8ed2263649419a6790e78881b1b8749f58b0a4c92c3927a7f75c0d4826ebfd5"
    end
  end

  def install
    bin.install "pulsenet"
    bin.install "pulsenet-edge" if File.exist?("pulsenet-edge")
    lib.install Dir["libpulsenet.*"] unless Dir["libpulsenet.*"].empty?
    include.install "pulsenet.h" if File.exist?("pulsenet.h")
  end

  test do
    assert_match "1.7.0", shell_output("#{bin}/pulsenet version")
  end
end
