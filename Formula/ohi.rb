class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.1/ohi-macos-arm64.gz"
      sha256 "299a2d1e4d4bc159d4f9845838feeffc41a813e64780637d4ffaa2846b4c1fa8"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.1/ohi-macos-x86_64.gz"
      sha256 "578dd4c53759a57c991d321042d49f7f16ec20cbab884c5ab5403eddc2e99c70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.1/ohi-linux-arm64.gz"
      sha256 "e918c60f82c22028b4f02a7702a02525f5d2f5dc64ee37b9a65a7db4f4135a1d"
    end
    on_intel do
      url "https://github.com/NeverBlink-OSS/ohi/releases/download/v0.19.1/ohi-linux-x86_64.gz"
      sha256 "f23541588bdf656196c88553b6804cadbbbcedb9149fab57be2f5fdd9b225660"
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
