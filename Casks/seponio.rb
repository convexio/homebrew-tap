cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.7"
  sha256 arm:          "54f564164ff441ad15d00de45b7978cebf7fa6a6ab1a059aa38ec84d76ad0864",
         intel:        "575d07674df5840a9f491d6bfa6962bc679be7f04a28d18d619eb8ed0377279a",
         arm64_linux:  "e9288e8f20561fe024f780deaa04b0911edec6f5db4e91fcb03e0482ea206c76",
         x86_64_linux: "b35c7bb06917bbe1b037b2578158c2f8068d5995e6cb7dc0015577ea3cd51653"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
