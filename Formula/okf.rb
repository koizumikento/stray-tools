class Okf < Formula
  desc "Offline command-line workbench for Open Knowledge Format bundles"
  homepage "https://github.com/koizumikento/okf-workbench"
  version "0.4.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.5/okf-cli-macos-aarch64.tar.gz"
      sha256 "4c9c74029ea8b0c2702740be6b37edb1f2062630e2c99c64c3c94f7253cef80a"
    else
      url "https://github.com/koizumikento/okf-workbench/releases/download/v0.4.5/okf-cli-macos-x86_64.tar.gz"
      sha256 "21fbae67868a6c8cc0f55649407d271e95f80a948c367eb1a3a48e23c994d7eb"
    end
  end

  def install
    bin.install "okf"
    prefix.install "LICENSE.txt"
    pkgshare.install "RUST_THIRD_PARTY_NOTICES.md"
  end

  test do
    output = shell_output("#{bin}/okf version")
    assert_match "0.4.5", output
  end
end
