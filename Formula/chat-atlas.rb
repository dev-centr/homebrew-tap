class ChatAtlas < Formula
  desc "Hybrid FTS5 and chained vector search across AI coding harnesses and chat services"
  homepage "https://github.com/dev-centr/chat-atlas"
  version "0.1.1"
  license "BSL-1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dev-centr/chat-atlas/releases/download/v0.1.1/chat-atlas-0.1.1-macos-arm64.zip"
      sha256 "0ddb2aba700aac7d4c1bc2427484fa564a790f1a7363fa63f5d2441595923176"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dev-centr/chat-atlas/releases/download/v0.1.1/chat-atlas-0.1.1-linux-x64.zip"
      sha256 "76eaaa485d34fb3332246f66fcf6d2b4a7ef3d71c63f43199fd39955fa2feace"
    end
  end

  def install
    bin.install "chat-atlas"
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "README.adoc" if File.exist?("README.adoc")
  end

  test do
    assert_match "Chat Atlas", shell_output("#{bin}/chat-atlas --version")
  end
end