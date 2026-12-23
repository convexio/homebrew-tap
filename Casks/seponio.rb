cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.4"
  sha256 arm:          "6f5e25030cf1dc307253f7f26b6a60a7a522af50dbd50fd6c4c7239fb98c8c3e",
         intel:        "a0ab811d0daa7cfd1f0dd5d732c8edba6571450cd191ed96733f89b69e815672",
         arm64_linux:  "c96cb6642b326b6d9dc10d0e438b25a06a1a5294b375b78b2f722c31210d66b0",
         x86_64_linux: "2b9d5ec40016d2907a22828f43b372147ff36df8f7c7fd2f3d0749c9d7e378dd"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
