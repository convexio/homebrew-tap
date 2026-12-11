cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.0"
  sha256 arm:   "cda12f4764c99d0e450495b4fd860512118a13939b306bf0a769e2db5c84177f",
         intel: "89fd243ddc1b25a488f44190c49f8039ee770ba154f6c51750d07d46c6514d10"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
