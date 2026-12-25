class Repodrive < Formula
  desc "Desktop GUI, virtual filesystem daemon, and drive mounter for Git history, branches, worktrees, and forge repos"
  homepage "https://github.com/dev-centr/repo-drive"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dev-centr/repo-drive/releases/download/v0.3.0/repodrive-0.3.0-macos-arm64.zip"
      sha256 "e3ac63d86890161114cd118253ea9110eadd9cb0332d088c491ea1eb0b40200b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dev-centr/repo-drive/releases/download/v0.3.0/repodrive-0.3.0-linux-x64.zip"
      sha256 "f4b2ce8bc1c9c2ecfb5d6e33182439c868bf7ea2409c82345d5a52a366e49df9"
    end
  end

  def install
    bin.install "repodrive" if File.exist?("repodrive")
    bin.install "repodrive-vfsd" if File.exist?("repodrive-vfsd")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
