cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.0"
  sha256 arm:   "c2211f0f2b020eb92566c63930e5e074b0bef181925b330d0b76f62c6e172316",
         intel: "f7b1dbe45abfa3ea6bf22a6fe74452b91e57895198f8376fc63b3c60ed7e5195"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
