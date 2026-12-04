class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.7/ohi-macos-arm64.gz"
      sha256 "e418b577997e3f45d252f6c1c94015bd14ae06f8f90a7f221d3012371b63f271"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.7/ohi-macos-x86_64.gz"
      sha256 "50faf7ff301fa1516ba5b515a89f74e06420f9a2f8e54febfb919576c675b1b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.7/ohi-linux-arm64.gz"
      sha256 "6adb4dad518597064baa6fb5821aebc4cc43382031786c945e14f566dc80c790"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.7/ohi-linux-x86_64.gz"
      sha256 "b1a92a6a6ed09fcd96f74100d099bc47c1cb40643fcf98a72dc5d3384aeffcba"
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
