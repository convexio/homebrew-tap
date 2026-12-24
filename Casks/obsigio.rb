cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.9.0"
  sha256 arm:          "4ef3570682e6adf52a10f56dee25f32bd0b3843ff0fc147a328eb328f71ef3dc",
         intel:        "38a59c36a2b9474c567391e23e0732e6bd3d19a9044ba188f60a1d543772d86a",
         arm64_linux:  "e6e806d3a8ddab1306d030ecfa20e33d52fb7f55c4d87ddb2a1e9d80a8b4fd2c",
         x86_64_linux: "257da820180caa367289a4a4eea3de3c4ca531b6cac83d9a1dddd070aa041b7f"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
