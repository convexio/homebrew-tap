cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.9.2"
  sha256 arm:          "16cd5ac5c86c66e8093f9263d42d9fdc2ec3701fc0b965a32b9f8aed002a16e6",
         intel:        "ab58f556f2a99938d92fe5f5a877fe19774f062a87f4e5bf4bf4ad7a7dd1ab61",
         arm64_linux:  "9cc382fa5b5e231d459418ceee254f9b8d2cd1be9c628c5b71c90660cd26f7dd",
         x86_64_linux: "aeaaf82aed0fa17cb81af3a6ab52da1d69000139aaa23a7b4a0f5deedf23be1e"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
