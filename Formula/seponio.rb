class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.8.0/seponio-0.8.0-darwin-arm64.tar.gz"
      sha256 "3a98906961dc4444babd5a9b3763069c08d126b5b311bbd5cbcfd36b713f126d"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.8.0/seponio-0.8.0-darwin-amd64.tar.gz"
      sha256 "df782daa120cab50e4ef87227525cfc9c908d94efb2b083f1183b20569550b01"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.8.0/seponio-0.8.0-linux-arm64.tar.gz"
      sha256 "081fdffaa3a050bf36c673534e678ff33ae599fd3fa3ce93841c830283c5a691"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.8.0/seponio-0.8.0-linux-amd64.tar.gz"
      sha256 "3554a3acb904bce23e49249643629aeec51185842e64ef74e44215721659f3e8"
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
