class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.6.1"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.6.1/obsigio-0.6.1-darwin-arm64.tar.gz"
      sha256 "b5ce96351a08f1e484b092817da4ba9961f149164ce53b3c0ac816717bc633ac"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.6.1/obsigio-0.6.1-darwin-amd64.tar.gz"
      sha256 "16d30434a1a632be9a99ae9443de984c35885d9557f85d68c84e0ea18b76ef11"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.6.1/obsigio-0.6.1-linux-arm64.tar.gz"
      sha256 "80f5990f36feabd8383beb710c979cbcb1ce403374f5dc01fa86c81e229f1869"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.6.1/obsigio-0.6.1-linux-amd64.tar.gz"
      sha256 "a9ee77e40ffe8d991ed727b57685845dc46b1144da7183002750564078b2684c"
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
