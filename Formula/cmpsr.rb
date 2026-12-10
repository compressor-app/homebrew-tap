# Written by update.sh from the release v1.0.0. Do not edit by hand.
class Cmpsr < Formula
  desc "Compress and convert images, video, audio and documents with Compressor"
  homepage "https://compressor.app/docs/api/cli"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.0/cmpsr-darwin-arm64.tar.gz"
      sha256 "39cb308a4c3ef8e8688b727f63d75d6c1fcd403d16b865e13fd3d46402ce1111"
    end

    on_intel do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.0/cmpsr-darwin-x64.tar.gz"
      sha256 "f6abcff0fbc45222cd6ede50d0d089fca1aa588a28fb44895a758eacaf1fb143"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.0/cmpsr-linux-arm64.tar.gz"
      sha256 "376879a78e73c51d5036018aae6981a64188e95ba61ee34537c74a99435d308e"
    end

    on_intel do
      url "https://github.com/compressor-app/compressor-cli/releases/download/v1.0.0/cmpsr-linux-x64.tar.gz"
      sha256 "108d546f93330687f6425808e2e3411f23523b75d2ae80f78eb6ed0a2e7ef2f6"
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
