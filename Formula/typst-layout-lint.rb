class TypstLayoutLint < Formula
  desc "Post-layout static/geometric linter for Typst PagedDocument frames"
  homepage "https://github.com/convexio/typst-layout-lint"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.2.0/typst-layout-lint-0.2.0-darwin-arm64.tar.gz"
      sha256 "034bf125b698050dda28abfb81c203df3125c79d420f1d48843002d511d753b8"
    end
    on_intel do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.2.0/typst-layout-lint-0.2.0-darwin-amd64.tar.gz"
      sha256 "89152befe441772699bd24e23eec666cd4379ab11f320374684c30e0e5824090"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.2.0/typst-layout-lint-0.2.0-linux-arm64.tar.gz"
      sha256 "b7757a33dd4707eb4330da8b1f91286a9a2cebab1653fd90a7c877f98fa584ec"
    end
    on_intel do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.2.0/typst-layout-lint-0.2.0-linux-amd64.tar.gz"
      sha256 "aa16f0fc7437d1f00f7fc2b79aed148b64739ee2751298b6b0061d22c9c37276"
    end
  end

  def install
    bin.install "typst-layout-lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/typst-layout-lint --version")
  end
end
