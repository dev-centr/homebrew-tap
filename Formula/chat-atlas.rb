class ChatAtlas < Formula
  desc "Hybrid FTS5 and vector search across AI coding harness and chat histories"
  homepage "https://github.com/dev-centr/chat-atlas"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dev-centr/chat-atlas/releases/download/v0.1.3/chat-atlas-0.1.3-macos-arm64.zip"
      sha256 "c4a67332e2f012c32e92bcc33567f60f45725304204ae9b245f29ab24c965b0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dev-centr/chat-atlas/releases/download/v0.1.3/chat-atlas-0.1.3-linux-x64.zip"
      sha256 "5da03bc9261d3a5bc942c491dbf25aa66525044b125febf598b8cefd51edad6d"
    end
  end

  def install
    bin.install "chat-atlas" if File.exist?("chat-atlas")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
