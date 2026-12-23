class Meditation < Formula
  desc "Fast native code and text editor with warm-resident launcher and mmap open"
  homepage "https://github.com/dev-centr/meditation"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dev-centr/meditation/releases/download/v0.1.1/meditation-0.1.1-macos-arm64.zip"
      sha256 "0558164d40ed9168e2ceb09a6fe6d8b2148fcfeb55084b43f72027be459ee5fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dev-centr/meditation/releases/download/v0.1.1/meditation-0.1.1-linux-x64.zip"
      sha256 "ad2a7c16e17a2af07542544eb66f942e6da98b7a16c1275cb2afff56e5a0eeb3"
    end
  end

  def install
    bin.install "meditation" if File.exist?("meditation")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
