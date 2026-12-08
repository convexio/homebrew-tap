cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.1.0"
  sha256 arm:   "c3cdb5c8ff18b65eb36e65f01c7a880bd178520fc4b4db66ecec61bbad34a43b",
         intel: "f1189c4349645aa333e249d8a5920fbebd0d5735936d0162da60d3a14cffdb4c"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
