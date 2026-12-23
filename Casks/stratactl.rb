cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.9.0"
  sha256 arm:   "b4478fa53988498f9f9ba3370506c40d9d7dd961e1306308367e0d97ab796c2e",
         intel: "956fed0b7aab333be997a63c2ae8f9b6f6463f21d269efe34fd3286e30879190"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
