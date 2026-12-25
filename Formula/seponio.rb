class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.4.5"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.5/seponio-0.4.5-darwin-arm64.tar.gz"
      sha256 "7c4037c3636cd153b9c305c9a85dc3f91d752b5721dee3b1072d33b6c7569ac4"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.5/seponio-0.4.5-darwin-amd64.tar.gz"
      sha256 "fa6e554562f87912decab7b0916c4be9e4ae9c8f82d4f8d1996a6c30aac16e72"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.4.5/seponio-0.4.5-linux-arm64.tar.gz"
      sha256 "81f632188952f7d60d244e16d4f7e74f3b98976b8707d4c772f9e8995aef726d"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.4.5/seponio-0.4.5-linux-amd64.tar.gz"
      sha256 "fe50f8d5137d711fe6454c1c769600366a4acc701783f26ca41fa9054c86e599"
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
