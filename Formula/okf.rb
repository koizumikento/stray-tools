class Okf < Formula
  desc "Offline command-line workbench for Open Knowledge Format bundles"
  homepage "https://github.com/koizumikento/okf-workbench"
  version "0.4.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.7/okf-cli-macos-aarch64.tar.gz"
      sha256 "fce3b89778c6b31ba9785d351533f0b00f4a05d4505bcca0f6f14af96112ab6e"
    else
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.7/okf-cli-macos-x86_64.tar.gz"
      sha256 "cd12fb46a2cd7deeaf4b7859cfeda4d5008f46f85af62ee4db2936229b5e721d"
    end
  end

  def install
    bin.install "okf"
    prefix.install "LICENSE.txt"
    pkgshare.install "RUST_THIRD_PARTY_NOTICES.md"
  end

  test do
    output = shell_output("#{bin}/okf version")
    assert_match "0.4.7", output
  end
end
