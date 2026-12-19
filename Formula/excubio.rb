class Excubio < Formula
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.2/excubio-0.1.2-darwin-arm64.tar.gz"
      sha256 "731df4b9d77cd812f2d7bbd1e702dbe5d1fe9ae51b07bd0e530646a4cedcca75"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.2/excubio-0.1.2-darwin-amd64.tar.gz"
      sha256 "c7edcafb99946be98df3d6cb53ecbdfb49d373b853c8c884ee96c046a878a1fc"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.2/excubio-0.1.2-linux-arm64.tar.gz"
      sha256 "62fa9d4e182510e66e43d8be1401799451a3a392cedb5ab3d2b12db45e47518e"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.2/excubio-0.1.2-linux-amd64.tar.gz"
      sha256 "c6ca3de2526dbb7437906081cc15af33c43be7e9f264678520fe8e89faa1f1ac"
    end
  end

  def install
    bin.install "excubio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/excubio --version")
  end
end
