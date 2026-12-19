cask "obsigio" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "67a84095f007f68fc47da8d30e4930dcde06fd44ccdec20c0085c1222b81ea30",
         intel: "5a55c37a01febccdca7e7628d58841fd6a11664cbc3139b1109b9936ca66c3a2"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-darwin-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
