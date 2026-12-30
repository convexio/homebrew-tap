class TypstLayoutLint < Formula
  desc "Post-layout static/geometric linter for Typst PagedDocument frames"
  homepage "https://github.com/convexio/typst-layout-lint"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.1.0/typst-layout-lint-0.1.0-darwin-arm64.tar.gz"
      sha256 "6047a1a0a36952601cbae7914d201501f71cddc6ec7e19d12dedf4acd2c51faf"
    end
    on_intel do
      url "https://github.com/convexio/typst-layout-lint/releases/download/v0.1.0/typst-layout-lint-0.1.0-darwin-amd64.tar.gz"
      sha256 "7aae70d0447dd76f8fe97403c39fd06709d0115d22237c3171de9cfea666c6a0"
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
