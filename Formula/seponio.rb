class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.0/seponio-0.4.0-darwin-arm64.tar.gz"
      sha256 "06c13be04f8a295a04b643b56958944ba251e44fb93aae7b479e22aebbd68fe9"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.0/seponio-0.4.0-linux-arm64.tar.gz"
      sha256 "7d9e4f7f14933c239c0653ebbd9f5fe2c4dce92e9dc66113b7ab9b530b698eda"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.0/seponio-0.4.0-linux-amd64.tar.gz"
      sha256 "a321c847005c09360c629b9d545cbe773f848c0b3cf1aafa473e94d6f578ed05"
    end
  end

  def install
    bin.install "seponio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seponio --version")
  end
end
