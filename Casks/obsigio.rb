cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.2"
  sha256 arm:          "a47dda579582b8e3ab87e6f602470c7036605f7327ea6d4b9890bb7c4c4bd348",
         intel:        "e3411225f72f212d7c4721ae403b73d00aab8319b91da15bc778e4e8c068cab8",
         arm64_linux:  "677ade7f61130874461221d4fca706560b33388c0911719372166c11342e1510",
         x86_64_linux: "b70229e59c5d7d051250b546de7fb1cc45eb87d2c572ade89b3a54f585f15711"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
