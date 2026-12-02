cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "f5b43719e0c965564b26ec46788c8855cea608ded9c20a54615b3691542c2580",
         intel: "3a082bc399ace7db151b5a5fb645c6b4f1f7e3a6cd01b1a38a8087c4b90dd9be"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
