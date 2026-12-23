class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.5.0/obsigio-0.5.0-darwin-arm64.tar.gz"
      sha256 "acfda9aa5444a132f1629b0697da2cf5dc4b1189dc3754180126be94c8e91c3f"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.5.0/obsigio-0.5.0-darwin-amd64.tar.gz"
      sha256 "aaee0f0868fffb6bddb969f34ae1fbcdae27884ddb4810134f4d5e9c44ec2025"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.5.0/obsigio-0.5.0-linux-arm64.tar.gz"
      sha256 "34c7dd325162cd677a2913a69e06daab29d7ecaed302807c057c5df734b19d26"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.5.0/obsigio-0.5.0-linux-amd64.tar.gz"
      sha256 "dd4f5c42dfbedb43d72179eea621c0b750ac412a9491a76df68d4972bff67cb0"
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
