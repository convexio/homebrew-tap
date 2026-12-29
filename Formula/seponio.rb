class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.9.1"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.9.1/seponio-0.9.1-darwin-arm64.tar.gz"
      sha256 "e0bd73aaa6c758c608948618f3a008cdf04e64e9c508d3a9719b6a04619f4fdf"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.9.1/seponio-0.9.1-darwin-amd64.tar.gz"
      sha256 "0c28eb19c80d8d63cfd9593aa3b2f01bce7d5524b5826016567d9a016e3da924"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.9.1/seponio-0.9.1-linux-arm64.tar.gz"
      sha256 "366085034905d1b55d169e5b8378702c877b7ed45a11c5b1e401b98e273ca188"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.9.1/seponio-0.9.1-linux-amd64.tar.gz"
      sha256 "c1c53e7d951a36af9db4b808c20dac5aa8c0040ddcbc47d1033029569d33f360"
    end
  end

  def install
    bin.install "seponio"
    generate_completions_from_executable(bin/"seponio", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seponio --version")
  end
end
