class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.9.0/obsigio-0.9.0-darwin-arm64.tar.gz"
      sha256 "4ef3570682e6adf52a10f56dee25f32bd0b3843ff0fc147a328eb328f71ef3dc"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.9.0/obsigio-0.9.0-darwin-amd64.tar.gz"
      sha256 "38a59c36a2b9474c567391e23e0732e6bd3d19a9044ba188f60a1d543772d86a"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.9.0/obsigio-0.9.0-linux-arm64.tar.gz"
      sha256 "e6e806d3a8ddab1306d030ecfa20e33d52fb7f55c4d87ddb2a1e9d80a8b4fd2c"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.9.0/obsigio-0.9.0-linux-amd64.tar.gz"
      sha256 "257da820180caa367289a4a4eea3de3c4ca531b6cac83d9a1dddd070aa041b7f"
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
