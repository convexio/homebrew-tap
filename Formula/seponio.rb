class Seponio < Formula
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://dl.seponio.com/seponio/0.5.1/seponio-0.5.1-darwin-arm64.tar.gz"
      sha256 "88bb1688dfde3d6b2eb65439aeaeb32ff3bd4d32ca8a3b20e70afb54141a00be"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.5.1/seponio-0.5.1-darwin-amd64.tar.gz"
      sha256 "f9c645adeb3b9aa5c7a26f0289b5c0be37e4d057704321fbf6c86cb8b5115ab8"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.seponio.com/seponio/0.5.1/seponio-0.5.1-linux-arm64.tar.gz"
      sha256 "8d3f47dacbf2abede53da6d25b432f1dd03345d3ed5bf2a014ab7ac912b637a5"
    end
    on_intel do
      url "https://dl.seponio.com/seponio/0.5.1/seponio-0.5.1-linux-amd64.tar.gz"
      sha256 "70b868189b234338ae90c2453f013363d17fd4132527db14f6089ba68919e051"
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
