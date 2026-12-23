cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.0"
  sha256 arm:          "acfda9aa5444a132f1629b0697da2cf5dc4b1189dc3754180126be94c8e91c3f",
         intel:        "aaee0f0868fffb6bddb969f34ae1fbcdae27884ddb4810134f4d5e9c44ec2025",
         arm64_linux:  "34c7dd325162cd677a2913a69e06daab29d7ecaed302807c057c5df734b19d26",
         x86_64_linux: "dd4f5c42dfbedb43d72179eea621c0b750ac412a9491a76df68d4972bff67cb0"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
