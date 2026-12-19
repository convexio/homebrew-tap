class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.1/seponio-0.4.1-darwin-arm64.tar.gz"
      sha256 "d1cecd238370e3bc13b27a0d99af830ec38a9a6d087a5687e2838b6172fa135e"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.1/seponio-0.4.1-darwin-amd64.tar.gz"
      sha256 "f8e2afc9f6931e7e2febc3afce0523c7b8d53cc4f35f189a897cddc1938ba716"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.1/seponio-0.4.1-linux-arm64.tar.gz"
      sha256 "58947584f5c8e6a29b8f5412e80a02014ae893478920668a224e2ae51b615b8d"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.1/seponio-0.4.1-linux-amd64.tar.gz"
      sha256 "7130616be6ade6554abb20fdbdbd6ec30cae8f427c7fb2df2e6f1ceefee41cf7"
    end
  end

  def install
    bin.install "seponio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seponio --version")
  end
end
