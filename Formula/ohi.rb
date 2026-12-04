class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.8/ohi-macos-arm64.gz"
      sha256 "0e0ddcd5e12918be0cc56a238ab602794bb8a099175ca766127be7509f82d746"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.8/ohi-macos-x86_64.gz"
      sha256 "6c1d4f20d966443a6222e18ea2acf1519c83b90dc7ae74970536198e11be1fd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.8/ohi-linux-arm64.gz"
      sha256 "cc131f6548c76cf07733dec3e97ed08284769479ca62cf7b4bcd96ac791b177b"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.18.8/ohi-linux-x86_64.gz"
      sha256 "852ff5cabb54e7dc3e3f281c56b295ab4f453651b778a69f649267de4650c4d0"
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
