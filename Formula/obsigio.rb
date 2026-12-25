class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.10.0/obsigio-0.10.0-darwin-arm64.tar.gz"
      sha256 "dc8905da3f236d675186d4881e47094d80272091fee3973ef99ee40ef6704a1a"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.10.0/obsigio-0.10.0-darwin-amd64.tar.gz"
      sha256 "18793c5dd87ecb113de24dfb3686b939cba4032e7f7b3466702be441dd3f00b4"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.10.0/obsigio-0.10.0-linux-arm64.tar.gz"
      sha256 "6e4ce84114754b01c7d3813e86edf4f893ef91e61c44e1215d39ec93f66b3faf"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.10.0/obsigio-0.10.0-linux-amd64.tar.gz"
      sha256 "2b4aee67934099f45cc849a22fa85b3f68973a15c4d4ab0d5433bd49c162a6fb"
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
