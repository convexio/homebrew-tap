class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.4"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.4/seponio-0.4.4-darwin-arm64.tar.gz"
      sha256 "6f5e25030cf1dc307253f7f26b6a60a7a522af50dbd50fd6c4c7239fb98c8c3e"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.4/seponio-0.4.4-darwin-amd64.tar.gz"
      sha256 "a0ab811d0daa7cfd1f0dd5d732c8edba6571450cd191ed96733f89b69e815672"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.4/seponio-0.4.4-linux-arm64.tar.gz"
      sha256 "c96cb6642b326b6d9dc10d0e438b25a06a1a5294b375b78b2f722c31210d66b0"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.4/seponio-0.4.4-linux-amd64.tar.gz"
      sha256 "2b9d5ec40016d2907a22828f43b372147ff36df8f7c7fd2f3d0749c9d7e378dd"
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
