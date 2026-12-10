class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.0/ohi-macos-arm64.gz"
      sha256 "eff0830712ebfa7d9d72f335c70fd130c2d36715b0ad453a97b8e9b46ba8ca67"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.0/ohi-macos-x86_64.gz"
      sha256 "0e1318674fb82f18dbd853a0d929a7baea8f42529ce9c62af1330dd21dbfee38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.0/ohi-linux-arm64.gz"
      sha256 "8d973c3242c8a3018ef93f49a725cdc3f88c5ffba32a6ec56c9374ca6b3d9920"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.0/ohi-linux-x86_64.gz"
      sha256 "997ba3508a974d90cbe9b990a7f43d0563e61b4c755711e898eb9bac374c2f87"
    end
  end

  def install
    os = OS.mac? ? "macos" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x86_64"
    bin.install "ohi-#{os}-#{arch}" => "ohi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ohi version")
  end
end
