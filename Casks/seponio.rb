cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.5"
  sha256 arm:          "7c4037c3636cd153b9c305c9a85dc3f91d752b5721dee3b1072d33b6c7569ac4",
         intel:        "fa6e554562f87912decab7b0916c4be9e4ae9c8f82d4f8d1996a6c30aac16e72",
         arm64_linux:  "81f632188952f7d60d244e16d4f7e74f3b98976b8707d4c772f9e8995aef726d",
         x86_64_linux: "fe50f8d5137d711fe6454c1c769600366a4acc701783f26ca41fa9054c86e599"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
