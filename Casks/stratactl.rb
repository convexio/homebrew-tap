cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.1"
  sha256 arm:   "70162eaa345274aee5de98e87e212ea6efc4bea93485d04212bf3be54883ab0c",
         intel: "21a003981a2196065e8cab4fe6edd6bb24dff8090d769a964b6922760bd2884c"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
