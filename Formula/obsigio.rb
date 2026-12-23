class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.4.0/obsigio-0.4.0-darwin-arm64.tar.gz"
      sha256 "1240e8f4f02f4f1d7de7bbf330ddee570f6c9729507ec7822853479b83bffd74"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.4.0/obsigio-0.4.0-darwin-amd64.tar.gz"
      sha256 "15bcb9c0d2a85fe78d30aea43744be93437cbc512ec981e9d1afac1e0e819448"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.4.0/obsigio-0.4.0-linux-arm64.tar.gz"
      sha256 "6332078ef2359b18fe87030846ff2a619e1aa0ea7b20f0d45581da389cd43e94"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.4.0/obsigio-0.4.0-linux-amd64.tar.gz"
      sha256 "77b94bce8b7d872bc827c45afff81215fcfb87d443ac527c2bfd00188ad712d1"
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
