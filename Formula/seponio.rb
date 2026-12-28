class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.7.0/seponio-0.7.0-darwin-arm64.tar.gz"
      sha256 "0d4f768d80a6dd2fc3f28ff5a8130338c3474d7a50c9a9497b14280efe333fb9"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.7.0/seponio-0.7.0-darwin-amd64.tar.gz"
      sha256 "af2d96a1923655d4ebcb3d733a4f61d95298823ce4f30ea60b0940b1e1e403cb"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.7.0/seponio-0.7.0-linux-arm64.tar.gz"
      sha256 "f294bf17450963e2d5738bf5ad59e7a219f365e7651bf80e30cd72fd7479defb"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.7.0/seponio-0.7.0-linux-amd64.tar.gz"
      sha256 "09b74b8f5f42b7b0d30c34319c8cbeb4f8daf098a099d4fa371a771f25cff919"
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
