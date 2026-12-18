class EquivalenceEngine < Formula
  desc "Core engine for the Equivalence Adaptation Ecosystem"
  homepage "https://github.com/dev-centr/equivalence-engine"
  url "https://github.com/dev-centr/equivalence-engine/releases/download/v1.4.0/equivalence-engine-macos-latest"
  version "1.4.0"

  def install
    bin.install "equivalence-engine-macos-latest" => "equivalence-engine"
  end

  test do
    system "#{bin}/equivalence-engine", "--help"
  end
end
