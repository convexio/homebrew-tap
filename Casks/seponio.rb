cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.8.0"
  sha256 arm:          "3a98906961dc4444babd5a9b3763069c08d126b5b311bbd5cbcfd36b713f126d",
         intel:        "df782daa120cab50e4ef87227525cfc9c908d94efb2b083f1183b20569550b01",
         arm64_linux:  "081fdffaa3a050bf36c673534e678ff33ae599fd3fa3ce93841c830283c5a691",
         x86_64_linux: "3554a3acb904bce23e49249643629aeec51185842e64ef74e44215721659f3e8"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
