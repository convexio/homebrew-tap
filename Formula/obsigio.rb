class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.1.0/obsigio-0.1.0-darwin-arm64.tar.gz"
      sha256 "67a84095f007f68fc47da8d30e4930dcde06fd44ccdec20c0085c1222b81ea30"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.1.0/obsigio-0.1.0-darwin-amd64.tar.gz"
      sha256 "5a55c37a01febccdca7e7628d58841fd6a11664cbc3139b1109b9936ca66c3a2"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.1.0/obsigio-0.1.0-linux-arm64.tar.gz"
      sha256 "fb31513efb07ceac5815e57a08fe1eccedbda2b244cffe9a35b0249587c8a7d3"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.1.0/obsigio-0.1.0-linux-amd64.tar.gz"
      sha256 "a77b2bdce4cdd2cc562099242bde7b0cb7634aed872a50578b17f7ffce5653c2"
    end
  end

  def install
    bin.install "obsigio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/obsigio --version")
  end
end
