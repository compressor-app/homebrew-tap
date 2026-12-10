# Written by update.sh from the release v1.0.1. Do not edit by hand.
class Cmpsr < Formula
  desc "Compress and convert images, video, audio and documents with Compressor"
  homepage "https://compressor.app/docs/api/cli"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.1/cmpsr-darwin-arm64.tar.gz"
      sha256 "43b02b828ea93961f017bf662c18ca11f1480054fcfb20d9862c9e2448b828b2"
    end

    on_intel do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.1/cmpsr-darwin-x64.tar.gz"
      sha256 "b5ebce0156cf54e5878215c49449d8f02097fba95698be42167c79da3f2d9cbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.1/cmpsr-linux-arm64.tar.gz"
      sha256 "308734140f83a4bb9f391ddff0ba78d1dd1ce8a1be19a314c66573b4a65ef4a0"
    end

    on_intel do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.1/cmpsr-linux-x64.tar.gz"
      sha256 "98c20fcdd7c2892b37ca1a3bbfa4fc5fbbe9362be8807f9de8ef8f9b9316787e"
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
