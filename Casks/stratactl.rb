cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.0"
  sha256 arm:   "b947f094822e4c7fb9da907a1b4ce86166df603dc2a6058c8e4eb05baed0d6b7",
         intel: "6699120811f1c1a8937e262f2b86046f3f32eeb1adf380b85489cdb1b8ef37b0"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
