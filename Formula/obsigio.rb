class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.7.0/obsigio-0.7.0-darwin-arm64.tar.gz"
      sha256 "331c03f797ddbd18b108a3efafe78338404c5ef693d14d8c79e8278e929c0b4a"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.7.0/obsigio-0.7.0-darwin-amd64.tar.gz"
      sha256 "d5cd5d4d0bb91198abe2da73e6bc7b26fa814073f47f9db34086e5915dffd18d"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.7.0/obsigio-0.7.0-linux-arm64.tar.gz"
      sha256 "2f766ee0c2dad662156ff0aea282d74ea3d163c74f0814d4e7526f96b2164f15"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.7.0/obsigio-0.7.0-linux-amd64.tar.gz"
      sha256 "47d32a0c48c9b0fcdbc0e06b1bb3e8f8ba139b40d98ea76fdb12cbc483bbd4f2"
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
