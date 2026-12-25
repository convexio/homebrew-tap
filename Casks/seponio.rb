cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.1"
  sha256 arm:          "88bb1688dfde3d6b2eb65439aeaeb32ff3bd4d32ca8a3b20e70afb54141a00be",
         intel:        "f9c645adeb3b9aa5c7a26f0289b5c0be37e4d057704321fbf6c86cb8b5115ab8",
         arm64_linux:  "8d3f47dacbf2abede53da6d25b432f1dd03345d3ed5bf2a014ab7ac912b637a5",
         x86_64_linux: "70b868189b234338ae90c2453f013363d17fd4132527db14f6089ba68919e051"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
