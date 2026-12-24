cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.7.0"
  sha256 arm:          "331c03f797ddbd18b108a3efafe78338404c5ef693d14d8c79e8278e929c0b4a",
         intel:        "d5cd5d4d0bb91198abe2da73e6bc7b26fa814073f47f9db34086e5915dffd18d",
         arm64_linux:  "2f766ee0c2dad662156ff0aea282d74ea3d163c74f0814d4e7526f96b2164f15",
         x86_64_linux: "47d32a0c48c9b0fcdbc0e06b1bb3e8f8ba139b40d98ea76fdb12cbc483bbd4f2"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
