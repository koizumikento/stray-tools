class Okf < Formula
  desc "Offline command-line workbench for Open Knowledge Format bundles"
  homepage "https://github.com/koizumikento/okf-workbench"
  version "0.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.3/okf-cli-macos-aarch64.tar.gz"
      sha256 "ece143d5439d5e49f65da9c80eafa66e6253c30a62ab180846bedf6bac4e8611"
    else
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.3/okf-cli-macos-x86_64.tar.gz"
      sha256 "ee5675855bef3bdffb62418ab1d9126c5d2cd5492f9d38b7b3429c96ca0071d1"
    end
  end

  def install
    bin.install "okf"
    prefix.install "LICENSE.txt"
    pkgshare.install "RUST_THIRD_PARTY_NOTICES.md"
  end

  test do
    output = shell_output("#{bin}/okf version")
    assert_match "0.4.3", output
  end
end
