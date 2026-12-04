#!/usr/bin/env bash
# Rewrites Formula/ohi.rb for the latest release of ohi and prints the release tag.
set -euo pipefail

repo=NeverBlink-OSS/ohi
tag=$(gh release view --repo "$repo" --json tagName --jq .tagName)
# A release exists before its files are built and uploaded.
if ! sums=$(gh release download "$tag" --repo "$repo" --pattern SHA256SUMS --output -); then
  echo "$tag has no SHA256SUMS yet, so the formula stays as it is." >&2
  exit 0
fi

url_and_sha256() {
  local file="ohi-$1.gz" sha256
  sha256=$(awk -v file="$file" '$2 == file { print $1 }' <<<"$sums")
  if [[ ! $sha256 =~ ^[0-9a-f]{64}$ ]]; then
    echo "SHA256SUMS of $tag has no checksum for $file." >&2
    return 1
  fi
  printf '      url "https://github.com/%s/releases/download/%s/%s"\n      sha256 "%s"\n' \
    "$repo" "$tag" "$file" "$sha256"
}

macos_arm64=$(url_and_sha256 macos-arm64)
macos_x86_64=$(url_and_sha256 macos-x86_64)
linux_arm64=$(url_and_sha256 linux-arm64)
linux_x86_64=$(url_and_sha256 linux-x86_64)

cat >"$(dirname "$0")/Formula/ohi.rb" <<EOF
class Ohi < Formula
  desc "Find and download ontologies, and validate and convert LinkML schemas"
  homepage "https://ohi.dev/"
  license "Apache-2.0"

  on_macos do
    on_arm do
$macos_arm64
    end
    on_intel do
$macos_x86_64
    end
  end

  on_linux do
    on_arm do
$linux_arm64
    end
    on_intel do
$linux_x86_64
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
EOF
echo "$tag"
