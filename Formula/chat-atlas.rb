class ChatAtlas < Formula
  desc "Hybrid FTS5 and chained vector search across AI coding harnesses and chat services"
  homepage "https://github.com/dev-centr/chat-atlas"
  version "0.1.0"
  license "BSL-1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dev-centr/chat-atlas/releases/download/v0.1.0/chat-atlas-0.1.0-macos-arm64.zip"
      sha256 "c3bfb613164c5b60496bc50a842a33159e29be16a89a2f590687673b1be824cf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dev-centr/chat-atlas/releases/download/v0.1.0/chat-atlas-0.1.0-linux-x64.zip"
      sha256 "f58063b7a65fe300d5dafff015bfa45fe76a958e804332c9c7e5359869b94e8d"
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