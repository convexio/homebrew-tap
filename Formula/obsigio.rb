class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.4.1/obsigio-0.4.1-darwin-arm64.tar.gz"
      sha256 "5a2c71325e742d99492674d3df95be11373bf7d8fe2b53e98d9515cdcfa52151"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.4.1/obsigio-0.4.1-darwin-amd64.tar.gz"
      sha256 "676c1e179964f273bedc40768eaa50879af0967e17b156dba4298bf2b13c9681"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.4.1/obsigio-0.4.1-linux-arm64.tar.gz"
      sha256 "b8fdd4978b012dbf0057ee891450a28569193cb92fed2cadfcdb3a7315edb69a"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.4.1/obsigio-0.4.1-linux-amd64.tar.gz"
      sha256 "16856209b6d1e70f867568fef933f26b61310848ed9ce120d7409a45a64858cb"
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
