class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.2.2/obsigio-0.2.2-darwin-arm64.tar.gz"
      sha256 "a47dda579582b8e3ab87e6f602470c7036605f7327ea6d4b9890bb7c4c4bd348"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.2.2/obsigio-0.2.2-darwin-amd64.tar.gz"
      sha256 "e3411225f72f212d7c4721ae403b73d00aab8319b91da15bc778e4e8c068cab8"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.2.2/obsigio-0.2.2-linux-arm64.tar.gz"
      sha256 "677ade7f61130874461221d4fca706560b33388c0911719372166c11342e1510"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.2.2/obsigio-0.2.2-linux-amd64.tar.gz"
      sha256 "b70229e59c5d7d051250b546de7fb1cc45eb87d2c572ade89b3a54f585f15711"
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
