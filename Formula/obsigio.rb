class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.3.1/obsigio-0.3.1-darwin-arm64.tar.gz"
      sha256 "29e767a163d4875a5096f6df99bd2868b46cdbe7aebd42a7982b79aac27ce4db"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.3.1/obsigio-0.3.1-darwin-amd64.tar.gz"
      sha256 "8153aaef4f8b6811033305cd06c86b3332d1ebcb74d987bcbf5aa821be40cef6"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.3.1/obsigio-0.3.1-linux-arm64.tar.gz"
      sha256 "5edbbc12063b531f0aeeb1563f98e9b1da25884f5047e60e5a5661f63387e4c2"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.3.1/obsigio-0.3.1-linux-amd64.tar.gz"
      sha256 "1afb5acc8d96b0497575b71b66516711a5747f39a4c930c29e283d1a03182317"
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
