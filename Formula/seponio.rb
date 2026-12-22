class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.3"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.3/seponio-0.4.3-darwin-arm64.tar.gz"
      sha256 "69e1bafba4bf57b3b1f0e62dbba71506d5ac67492e73ab32ca64a346f524efc8"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.3/seponio-0.4.3-darwin-amd64.tar.gz"
      sha256 "9a69ea04b847f010a3f56cd9dcdf209addc529b8506526c0d47de1209f4158eb"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.3/seponio-0.4.3-linux-arm64.tar.gz"
      sha256 "19bfcfec7a092a0b30498355e005b9080f40327189fc449f22aa7167094bba34"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.3/seponio-0.4.3-linux-amd64.tar.gz"
      sha256 "41e5086bede6e54463695734a46f833c2e6cd441a5da266507bafc72936e2b18"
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
