class Meditation < Formula
  desc "Fast native code and text editor with warm-resident launcher, Typst preview, and version history"
  homepage "https://github.com/dev-centr/meditation"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dev-centr/meditation/releases/download/v0.2.0/meditation-0.2.0-macos-arm64.zip"
      sha256 "5b4fa4b633670fdf17c0246659e0f0a78e3b3592c03abe7931be291f58af92b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dev-centr/meditation/releases/download/v0.2.0/meditation-0.2.0-linux-x64.zip"
      sha256 "f251c204516834c5bc3b3a1a7ad79d6d459e31110454a357e2eaed5771ec4800"
    end
  end

  def install
    bin.install "meditation" if File.exist?("meditation")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
