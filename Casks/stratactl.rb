cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.2.0"
  sha256 arm:   "16755d8768f1164a1c5670190fd494a799d3e3c0f1cb197f31e95e2c30732b03",
         intel: "eb066059b28c19d29c8fd795ccf5cb2bda764eecc6659be6c8d7d22a7701a5ad"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
