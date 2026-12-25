cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.6"
  sha256 arm:          "dde797e0da1a7d8a37cf5bbd16111b614370c8fffc00253e1e9ea508b0bdb78c",
         intel:        "b75498aa6e3a4bcb8a9042cf9050f6aaba5e167305f507ecec5b75a1d3adaac6",
         arm64_linux:  "5e7653f638fdbc2376fd481cee14f7d87ad73d5e1556fa5bf02432e67e612497",
         x86_64_linux: "7fd3be24c2b88fd9d7305e66e0b00dbef6b8b7741c1f599ce95608d533916f2c"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
