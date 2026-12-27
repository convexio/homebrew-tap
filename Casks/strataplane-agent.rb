cask "strataplane-agent" do
  arch arm: "arm64", intel: "amd64"

  version "1.12.0"
  sha256 arm:   "e0a6e5f191a592c2e583edc615d97992ffb22e53f2de12afdc539e630a97a169",
         intel: "b24c9e7332866e3a1f46152e4dad06b616c3c0398d476b8706e659e46004cb0b"

  url "https://dl.strataplane.com/strataplane/#{version}/strataplane-agent-#{version}-darwin-#{arch}.tar.gz"
  name "strataplane-agent"
  desc "Synthetic test runner for Strataplane"
  homepage "https://strataplane.com"

  binary "strataplane-agent"
end
