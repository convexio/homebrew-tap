cask "stratactl" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "1.8.0"
  sha256 arm:          "e7b60645df2e3f619fffcee5d6273de9a60d8791d30bc64e55c1ae5e5b0d0dd9",
         intel:        "5bb07a52657fe357f3927b4aef294a33088f40a3df72ceacce34c143ac5845d7",
         arm64_linux:  "d6ecf4b4f89ec7bd4fcd793e0bfc6c83c5b2edcd64406a347ba021b0e0dbc8d6",
         x86_64_linux: "d3584a72d1070b830755592474e07c04c4f19a8082bd8a80442ceed77530b7c2"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-#{os}-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
