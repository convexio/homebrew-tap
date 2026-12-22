cask "obsigio" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.1"
  sha256 arm:   "4e460406e487b021207fd68da5c3dc082266a561f1a1f4a6f8af04a972979e45",
         intel: "620d926c05b1f340583765dd2cdb0a4fed0e068a95635bb8a92ee2b02289bfb0"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-darwin-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
