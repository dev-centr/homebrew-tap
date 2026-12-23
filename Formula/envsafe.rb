class Envsafe < Formula
  desc "Secret-isolation and environment variable schema tool"
  homepage "https://github.com/dev-centr/envsafe"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dev-centr/envsafe/releases/download/v0.2.2/envsafe-0.2.2-macos-arm64.tar.gz"
      sha256 "d92a9d4b03ddf5346fcfd21424d90299ef56e0d0c3a764cbd9c7e2485d81bd69"
    end
    on_intel do
      url "https://github.com/dev-centr/envsafe/releases/download/v0.2.2/envsafe-0.2.2-macos-universal.tar.gz"
      sha256 "b5670a570d569cff866275800c37ccb388e38b46e76d444463fd61b7da2d0c89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dev-centr/envsafe/releases/download/v0.2.2/envsafe-0.2.2-linux-arm64.tar.gz"
      sha256 "52dd3d296b867dd33930cd31610123dcdff85fab9090e39ad9ad1e0288a3a12e"
    end
    on_intel do
      url "https://github.com/dev-centr/envsafe/releases/download/v0.2.2/envsafe-0.2.2-linux-x64.tar.gz"
      sha256 "44918ea2c58dd2e684f19778e606fe273a8812fe46c1611693721374b6912861"
    end
  end

  def install
    bin.install "envsafe" if File.exist?("envsafe")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
