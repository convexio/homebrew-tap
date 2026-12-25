class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.5.2"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.5.2/seponio-0.5.2-darwin-arm64.tar.gz"
      sha256 "108544d82722d675aa6fae69af4b192c4563254cd3c53534c0bfef0a6e4d8b90"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.5.2/seponio-0.5.2-darwin-amd64.tar.gz"
      sha256 "0140f0ca72183e3b15ec458d7db6c6da38473391282834b81567b7d68215d6c6"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.5.2/seponio-0.5.2-linux-arm64.tar.gz"
      sha256 "b5cf8d7351fe85172373aa164283081f2246e571eed7bb3faa00bb5b6fcee783"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.5.2/seponio-0.5.2-linux-amd64.tar.gz"
      sha256 "55327ef2107401a94471b02a33d424703e1e1483b50baabc33bee67e9be238da"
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
