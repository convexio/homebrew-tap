class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.9.1"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.9.1/obsigio-0.9.1-darwin-arm64.tar.gz"
      sha256 "13b97790c40a408a7552f98d3936ca052d61a40ff2ca5812f5693dd4ca737431"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.9.1/obsigio-0.9.1-darwin-amd64.tar.gz"
      sha256 "0c56008c9ef78690996c953199190c68e0ef02ef7efc5ed05f1e65dcecbb7b31"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.9.1/obsigio-0.9.1-linux-arm64.tar.gz"
      sha256 "d9efdd99db8e13437eb1d07caf56e6c7517e61c6743167cc87396b148477ecf7"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.9.1/obsigio-0.9.1-linux-amd64.tar.gz"
      sha256 "a8047da3f5ebb2745a7b507660524183581305fd7eb71df8f91b12499c61f047"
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
