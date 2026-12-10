#!/bin/sh
# Writes Formula/cmpsr.rb for the newest release of compressor-app/compressor-cli.
# The formula installs the binary that the release carries; nothing is compiled.
set -eu

cd "$(dirname "$0")"

REPO="compressor-app/compressor-cli"
TAG="${1:-$(curl -fsSL -o /dev/null -w '%{url_effective}' "https://github.com/$REPO/releases/latest" | sed 's#.*/tag/##')}"
VERSION="${TAG#v}"
BASE="https://github.com/$REPO/releases/download/$TAG"
SUMS="$(curl -fsSL "$BASE/checksums.txt")"

sum() {
    value="$(printf '%s\n' "$SUMS" | awk -v name="$1" '$2 == name { print $1 }')"

    [ -n "$value" ] || { echo "no checksum for $1 in $TAG" >&2; exit 1; }

    echo "$value"
}

cat > Formula/cmpsr.rb <<RUBY
# Written by update.sh from the release $TAG. Do not edit by hand.
class Cmpsr < Formula
  desc "Compress and convert images, video, audio and documents with Compressor"
  homepage "https://compressor.app/docs/api/cli"
  version "$VERSION"
  license "MIT"

  on_macos do
    on_arm do
      url "$BASE/cmpsr-darwin-arm64.tar.gz"
      sha256 "$(sum cmpsr-darwin-arm64.tar.gz)"
    end

    on_intel do
      url "$BASE/cmpsr-darwin-x64.tar.gz"
      sha256 "$(sum cmpsr-darwin-x64.tar.gz)"
    end
  end

  on_linux do
    on_arm do
      url "$BASE/cmpsr-linux-arm64.tar.gz"
      sha256 "$(sum cmpsr-linux-arm64.tar.gz)"
    end

    on_intel do
      url "$BASE/cmpsr-linux-x64.tar.gz"
      sha256 "$(sum cmpsr-linux-x64.tar.gz)"
    end
  end

  def install
    bin.install "cmpsr"
    generate_completions_from_executable(bin/"cmpsr", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmpsr --version")
  end
end
RUBY

echo "Formula/cmpsr.rb is at $VERSION"
