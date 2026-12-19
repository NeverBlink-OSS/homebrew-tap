class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.3/ohi-macos-arm64.gz"
      sha256 "e9375ce4e6775f840405bcb087b30bcec7e669e9d837e26f270d46bd9edc0701"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.3/ohi-macos-x86_64.gz"
      sha256 "6f29ca557b6f83aef7e7f202192bbd1a8b9b333eba5680ca32a60f4643398cfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.3/ohi-linux-arm64.gz"
      sha256 "703e2d4a383ffc03c237a936786477e568b0039ae0a6cd26ee28fdd40ca80be1"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.3/ohi-linux-x86_64.gz"
      sha256 "45c98f493ffe29e261c2124583fff9e199bd0e4e1894f46d82661bbf424ded27"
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
