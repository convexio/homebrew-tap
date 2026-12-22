class Dirlume < Formula
  desc "Native macOS disk explorer, developer cache recognizer, and Time Machine exclusion auditor CLI"
  homepage "https://github.com/convexio/dirlume"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/convexio/dirlume/releases/download/v0.1.1/dirlume-0.1.1-darwin-arm64.tar.gz"
      sha256 "e9e3be945e2429192e62d9aa92e987ea77e74739bc884180e1a8e9c3e375096d"
    end
  end

  def install
    libexec.install "dirlume"
    libexec.install "Dirlume_Classification.bundle"
    bin.install_symlink libexec/"dirlume"
    generate_completions_from_executable(bin/"dirlume", "completions")
  end

  test do
    refute_match "unavailable", shell_output("#{bin}/dirlume version")
  end
end
