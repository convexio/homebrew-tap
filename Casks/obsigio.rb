cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.9.1"
  sha256 arm:          "13b97790c40a408a7552f98d3936ca052d61a40ff2ca5812f5693dd4ca737431",
         intel:        "0c56008c9ef78690996c953199190c68e0ef02ef7efc5ed05f1e65dcecbb7b31",
         arm64_linux:  "d9efdd99db8e13437eb1d07caf56e6c7517e61c6743167cc87396b148477ecf7",
         x86_64_linux: "a8047da3f5ebb2745a7b507660524183581305fd7eb71df8f91b12499c61f047"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
