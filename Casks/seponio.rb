cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.2"
  sha256 arm:          "108544d82722d675aa6fae69af4b192c4563254cd3c53534c0bfef0a6e4d8b90",
         intel:        "0140f0ca72183e3b15ec458d7db6c6da38473391282834b81567b7d68215d6c6",
         arm64_linux:  "b5cf8d7351fe85172373aa164283081f2246e571eed7bb3faa00bb5b6fcee783",
         x86_64_linux: "55327ef2107401a94471b02a33d424703e1e1483b50baabc33bee67e9be238da"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
