cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.9.0"
  sha256 arm:          "02c06af5ca2a1e968f6382a2cd9b261fd8a2ab6e779920d4f9ade2bcf1aa0487",
         intel:        "f101f451aa06fd2524cb0c1d4c97f0b9c9daf250e112abca02c0fe90e2d6ef86",
         arm64_linux:  "7502af0b3f930498f33ba9310f20b891d8540105c32395ab34c4bcbafce99947",
         x86_64_linux: "7ff1ad4c002463c27a678aac774f00f1952a99c87608484d22b7675b9e3128e3"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
