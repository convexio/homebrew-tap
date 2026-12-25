class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.6"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.6/seponio-0.4.6-darwin-arm64.tar.gz"
      sha256 "dde797e0da1a7d8a37cf5bbd16111b614370c8fffc00253e1e9ea508b0bdb78c"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.6/seponio-0.4.6-darwin-amd64.tar.gz"
      sha256 "b75498aa6e3a4bcb8a9042cf9050f6aaba5e167305f507ecec5b75a1d3adaac6"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.6/seponio-0.4.6-linux-arm64.tar.gz"
      sha256 "5e7653f638fdbc2376fd481cee14f7d87ad73d5e1556fa5bf02432e67e612497"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.6/seponio-0.4.6-linux-amd64.tar.gz"
      sha256 "7fd3be24c2b88fd9d7305e66e0b00dbef6b8b7741c1f599ce95608d533916f2c"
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
