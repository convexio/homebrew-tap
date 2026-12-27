cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.12.0"
  sha256 arm:   "efda182172aa538166719b2bd087f6388e572e922a15c124cb45f9c46faff410",
         intel: "5855a5a862e36efb95a13ae4bee3cf239b508dc1a6181aeee736628b24b8e070"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
