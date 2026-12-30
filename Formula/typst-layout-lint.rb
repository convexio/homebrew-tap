class TypstLayoutLint < Formula
  desc "Post-layout static/geometric linter for Typst PagedDocument frames"
  homepage "https://github.com/convexio/typst-layout-lint"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.1.0/typst-layout-lint-0.1.0-darwin-arm64.tar.gz"
      sha256 "557460b9b7d058c3800bd27577e5c6e8325495d252cc2a0e9646f252e5a7af13"
    end
    on_intel do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.1.0/typst-layout-lint-0.1.0-darwin-amd64.tar.gz"
      sha256 "682212a6682af32c7d77655cdd8523d9f22fce90e346750649f008fe90dacc23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.1.0/typst-layout-lint-0.1.0-linux-arm64.tar.gz"
      sha256 "cef0d943855832667272b788a95eff72e2679960a79cc39c600c1738ff53ec48"
    end
    on_intel do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.1.0/typst-layout-lint-0.1.0-linux-amd64.tar.gz"
      sha256 "a10a1d032d954eef1308c1a2b687da18f27874c8fc7125818876908d027efe0d"
    end
  end

  def install
    bin.install "typst-layout-lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/typst-layout-lint --version")
  end
end
