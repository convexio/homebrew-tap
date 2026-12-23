class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.2.3/obsigio-0.2.3-darwin-arm64.tar.gz"
      sha256 "03c55dc43e93f52fe15d378f51deded45965185e85966641ff0b01fc0ea3aa08"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.2.3/obsigio-0.2.3-darwin-amd64.tar.gz"
      sha256 "9564f90130cef14358ca02c6a4ec11086e3ad11e61bf0752db397cd21e2b2c83"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.2.3/obsigio-0.2.3-linux-arm64.tar.gz"
      sha256 "f05ca550e29558e45159e10e0a7ce986ff867945e5f61cd8fc25e499dd5b3821"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.2.3/obsigio-0.2.3-linux-amd64.tar.gz"
      sha256 "dcd9a86c0e0010ee88fe79fc1e078d7f127e0524202d6cb6bbf73d1dd252d494"
    end
  end

  def install
    bin.install "obsigio"
    generate_completions_from_executable(bin/"obsigio", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/obsigio --version")
  end
end
