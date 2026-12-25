cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.0"
  sha256 arm:          "c422e2ec56417a476fe489167b078c8a9f9e21983c7bdef9f12275491ef69c6b",
         intel:        "51b78153ea914052358f03d8c95f9edcd9e91b9fa03790be03d6be14dcf8aebf",
         arm64_linux:  "d771fd9ee52fb6ef8dfbff6f39b1554df9fc5d48cba5ec9aabc2a59593179f25",
         x86_64_linux: "c9800c31227becf51869b3bc48da920acf07322963370afa29472d56fb58188a"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
