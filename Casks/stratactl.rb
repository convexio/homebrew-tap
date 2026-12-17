cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.7.0"
  sha256 arm:   "b2005b9c2c67167b7f7034af9d321620bb911f96d774a0cae51d5a27f7a36b4c",
         intel: "c6e3dc7dd29144e57ea65234a932c7f0b77dc071750a065b0239529ceb096b1f"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
