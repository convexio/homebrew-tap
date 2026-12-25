class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.7"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.7/seponio-0.4.7-darwin-arm64.tar.gz"
      sha256 "54f564164ff441ad15d00de45b7978cebf7fa6a6ab1a059aa38ec84d76ad0864"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.7/seponio-0.4.7-darwin-amd64.tar.gz"
      sha256 "575d07674df5840a9f491d6bfa6962bc679be7f04a28d18d619eb8ed0377279a"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.7/seponio-0.4.7-linux-arm64.tar.gz"
      sha256 "e9288e8f20561fe024f780deaa04b0911edec6f5db4e91fcb03e0482ea206c76"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.7/seponio-0.4.7-linux-amd64.tar.gz"
      sha256 "b35c7bb06917bbe1b037b2578158c2f8068d5995e6cb7dc0015577ea3cd51653"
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
