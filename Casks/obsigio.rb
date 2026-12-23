cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.0"
  sha256 arm:          "bd30d6bee43612f917848450334d1c25c1a6cf3266839b56e5eb556cd505c26e",
         intel:        "a99d83097589c7a600f273b208713b7fcaf1ce7141febd31c0724bfa941f2e70",
         arm64_linux:  "10474d1e0c83609e21f54a9a68b9e41cf9f76a11c1ebfb034a4fc620773d78c9",
         x86_64_linux: "85261e0b6f67a93a6921a96bb03f8dfacf320c7486a82d481313d3d506c56c9e"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
