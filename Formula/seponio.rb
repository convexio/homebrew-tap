class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.5.0/seponio-0.5.0-darwin-arm64.tar.gz"
      sha256 "c422e2ec56417a476fe489167b078c8a9f9e21983c7bdef9f12275491ef69c6b"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.5.0/seponio-0.5.0-darwin-amd64.tar.gz"
      sha256 "51b78153ea914052358f03d8c95f9edcd9e91b9fa03790be03d6be14dcf8aebf"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.5.0/seponio-0.5.0-linux-arm64.tar.gz"
      sha256 "d771fd9ee52fb6ef8dfbff6f39b1554df9fc5d48cba5ec9aabc2a59593179f25"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.5.0/seponio-0.5.0-linux-amd64.tar.gz"
      sha256 "c9800c31227becf51869b3bc48da920acf07322963370afa29472d56fb58188a"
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
