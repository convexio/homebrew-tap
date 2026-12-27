cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.0"
  sha256 arm:   "a364851b8d29512cc83d35999d04e6b929aa0c6798d17d02d6fafdc58de6fe6b",
         intel: "bc8f320fcd69d4847b3d3b67c79b39caee92cbd3c22d71f787310118db8bccce"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
