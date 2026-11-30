cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0-rc.8"
  sha256 arm:   "68ad3fb4a6ce1e00e02d8e75b8962b55d61d79e4a168487019dae0fb80509b27",
         intel: "c7fa1865820fca96fadd786306b73dd432b3234fcac19dfbcf0eb6200a7b4e49"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
