class Repodrive < Formula
  desc "Virtual filesystem daemon and drive mounter for Git history, branches, worktrees, and forge repos"
  homepage "https://github.com/dev-centr/repo-drive"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dev-centr/repo-drive/releases/download/v0.2.0/repodrive-0.2.0-macos-arm64.zip"
      sha256 "ab3c7ec64a1cb108947399f8ae0e60b15d38b310e709b71ca9ba08d9a5a8e6b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dev-centr/repo-drive/releases/download/v0.2.0/repodrive-0.2.0-linux-x64.zip"
      sha256 "01628a90463d47c5bb709e2c52ba84ecfa1154bd4437cd77c391fd995f64bbdc"
    end
  end

  def install
    bin.install "repodrive" if File.exist?("repodrive")
    bin.install "repodrive-vfsd" if File.exist?("repodrive-vfsd")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
