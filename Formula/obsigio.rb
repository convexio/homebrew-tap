class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.2.1/obsigio-0.2.1-darwin-arm64.tar.gz"
      sha256 "4e460406e487b021207fd68da5c3dc082266a561f1a1f4a6f8af04a972979e45"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.2.1/obsigio-0.2.1-darwin-amd64.tar.gz"
      sha256 "620d926c05b1f340583765dd2cdb0a4fed0e068a95635bb8a92ee2b02289bfb0"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.2.1/obsigio-0.2.1-linux-arm64.tar.gz"
      sha256 "d50b467aa50c03a01b700c232e39a4264c2d942a52dca385bd931671ca2e7f5d"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.2.1/obsigio-0.2.1-linux-amd64.tar.gz"
      sha256 "aba9ced38eb51b32bb4525acf129e8f63f3eeb2151721113c79469d228e4dfea"
    end
  end

  def install
    bin.install "obsigio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/obsigio --version")
  end
end
