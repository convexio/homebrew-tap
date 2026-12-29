class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.9.0/seponio-0.9.0-darwin-arm64.tar.gz"
      sha256 "02c06af5ca2a1e968f6382a2cd9b261fd8a2ab6e779920d4f9ade2bcf1aa0487"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.9.0/seponio-0.9.0-darwin-amd64.tar.gz"
      sha256 "f101f451aa06fd2524cb0c1d4c97f0b9c9daf250e112abca02c0fe90e2d6ef86"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.9.0/seponio-0.9.0-linux-arm64.tar.gz"
      sha256 "7502af0b3f930498f33ba9310f20b891d8540105c32395ab34c4bcbafce99947"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.9.0/seponio-0.9.0-linux-amd64.tar.gz"
      sha256 "7ff1ad4c002463c27a678aac774f00f1952a99c87608484d22b7675b9e3128e3"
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
