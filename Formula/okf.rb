class Okf < Formula
  desc "Offline command-line workbench for Open Knowledge Format bundles"
  homepage "https://github.com/koizumikento/okf-workbench"
  version "0.4.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.4/okf-cli-macos-aarch64.tar.gz"
      sha256 "d3be843340f5083ac191b89ec0a0a73ba4a320e0ecd21f974459a40a9679cbde"
    else
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.4/okf-cli-macos-x86_64.tar.gz"
      sha256 "e3e23579fe83851df629f1400d0ee4a0689388679604f6fe7d82c0b839001bf4"
    end
  end

  def install
    bin.install "okf"
    prefix.install "LICENSE.txt"
    pkgshare.install "RUST_THIRD_PARTY_NOTICES.md"
  end

  test do
    output = shell_output("#{bin}/okf version")
    assert_match "0.4.4", output
  end
end
