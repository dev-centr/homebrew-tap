class Rulesd < Formula
  desc "Agent rules manager daemon and CLI"
  homepage "https://github.com/dev-centr/agent-rules-manager"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/dev-centr/agent-rules-manager/releases/download/v0.1.0/rulesd-macos.tar.gz"
    sha256 "5f49addd29709f73beedc71501fa3bb09f0064a0f26ead61de86ee873fe96177"
  end

  on_linux do
    url "https://github.com/dev-centr/agent-rules-manager/releases/download/v0.1.0/rulesd-linux.tar.gz"
    sha256 "6c3c8b230859224662191414e64478aab2d405fa504f11723d10a9410ad3e02e"
  end

  def install
    bin.install "rulesd" if File.exist?("rulesd")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
