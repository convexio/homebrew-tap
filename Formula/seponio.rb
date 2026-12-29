class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.9.2"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.9.2/seponio-0.9.2-darwin-arm64.tar.gz"
      sha256 "16cd5ac5c86c66e8093f9263d42d9fdc2ec3701fc0b965a32b9f8aed002a16e6"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.9.2/seponio-0.9.2-darwin-amd64.tar.gz"
      sha256 "ab58f556f2a99938d92fe5f5a877fe19774f062a87f4e5bf4bf4ad7a7dd1ab61"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.9.2/seponio-0.9.2-linux-arm64.tar.gz"
      sha256 "9cc382fa5b5e231d459418ceee254f9b8d2cd1be9c628c5b71c90660cd26f7dd"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.9.2/seponio-0.9.2-linux-amd64.tar.gz"
      sha256 "aeaaf82aed0fa17cb81af3a6ab52da1d69000139aaa23a7b4a0f5deedf23be1e"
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
