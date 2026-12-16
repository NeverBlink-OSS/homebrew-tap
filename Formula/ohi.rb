class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.2/ohi-macos-arm64.gz"
      sha256 "7aac6329569e8b70afbfbd584a9281e46f34aa101593ff913963c5aa4a7a8de4"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.2/ohi-macos-x86_64.gz"
      sha256 "0f5f9d26cab2bd2806082930c142c3b664f5ea7b4eddf1945a6361936f3f3e5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.2/ohi-linux-arm64.gz"
      sha256 "b85aad7fc827e822f1cabf65e4f0cc4e3f2a814851d18b1209203efb8ca85d87"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.2/ohi-linux-x86_64.gz"
      sha256 "97de987ae0340e29f18c21804b0a9de6612a7fef06a30925c99f3b36ba4db80e"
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
