class Obsigio < Formula
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.8.0/obsigio-0.8.0-darwin-arm64.tar.gz"
      sha256 "84258c219855f25202326e38c0a6efbb708c1d8e5d982228ed7e72496ff83bae"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.8.0/obsigio-0.8.0-darwin-amd64.tar.gz"
      sha256 "8ef20dfd5294198b97f0ae0edfacf60ed12cd303a22696e5bdf06a4b323fbda6"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.obsigio.com/obsigio/0.8.0/obsigio-0.8.0-linux-arm64.tar.gz"
      sha256 "6b452eba516de9188ae1d630414038509e5370e11120da148075f9901ed55155"
    end
    on_intel do
      url "https://dl.obsigio.com/obsigio/0.8.0/obsigio-0.8.0-linux-amd64.tar.gz"
      sha256 "f16c3a69bd813d36f1116a1c351f919877f4203944461b6ee7ffdbb1eef0d5a4"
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
