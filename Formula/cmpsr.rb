# Written by update.sh from the release v1.0.2. Do not edit by hand.
class Cmpsr < Formula
  desc "Compress and convert images, video, audio and documents with Compressor"
  homepage "https://compressor.app/docs/api/cli"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.2/cmpsr-darwin-arm64.tar.gz"
      sha256 "9dc275a7cc5cdd65d7570827943d6fe425fc50f8fb496476cf56871759b0547f"
    end

    on_intel do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.2/cmpsr-darwin-x64.tar.gz"
      sha256 "bfb8bd5e6da4a32a2e7d2bdac0d126320f9e6473f0f10841ffa25c7c940eec04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.2/cmpsr-linux-arm64.tar.gz"
      sha256 "e0548c91c777142402cf85da0fcb9b3aa463abef14a6b1b0bbf5046b92af4226"
    end

    on_intel do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.2/cmpsr-linux-x64.tar.gz"
      sha256 "5c4ae51c2403d8b0a75ccae6c642df20e64b49cbe8078442f8d4df4894697df3"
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
