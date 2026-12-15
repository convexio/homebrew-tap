cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.0"
  sha256 arm:   "d53e2585784458640719feb25168e6f095ccfc1430f78d42aecb92e26261e0ff",
         intel: "3cabfb90c1a46a32fe2ad5bb88721e04c87a94f5db92e68a80a503e6cc833213"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
