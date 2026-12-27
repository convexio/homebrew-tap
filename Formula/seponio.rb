class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.6.0/seponio-0.6.0-darwin-arm64.tar.gz"
      sha256 "8287bdb851d65268ffdeee575d6cbbf7ae65356f13923501ac5beb532f176c92"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.6.0/seponio-0.6.0-darwin-amd64.tar.gz"
      sha256 "82af6c69b66d735611b18b902ec94b41dbcbb9110d6b236d73f58709fe2fffe7"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.6.0/seponio-0.6.0-linux-arm64.tar.gz"
      sha256 "85d74515eb5b2b877cdac2ad951433301616e7f3ed1fdd640b350ea711923991"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.6.0/seponio-0.6.0-linux-amd64.tar.gz"
      sha256 "7a8b635900a85c749fa0cd220bdc69e7400587e33ab2e2666210d62d2187b662"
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
