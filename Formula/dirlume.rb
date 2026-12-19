class Dirlume < Formula
  desc "Native macOS disk explorer, developer cache recognizer, and Time Machine exclusion auditor CLI"
  homepage "https://github.com/convexio/dirlume"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/convexio/dirlume/releases/download/v0.1.0/dirlume-0.1.0-darwin-arm64.tar.gz"
      sha256 "5e7ef0675c67f7c26612a04b68f114c7b6d9f3ec8aecde8e418963fa55e3e526"
    end
  end

  def install
    libexec.install "dirlume"
    libexec.install "Dirlume_Classification.bundle"
    bin.install_symlink libexec/"dirlume"
  end

  test do
    refute_match "unavailable", shell_output("#{bin}/dirlume version")
  end
end
