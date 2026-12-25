cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.10.0"
  sha256 arm:   "07cb06d23f8f8bdec4aa4771aa92a3e947113d6cb95797f90fec5c874f8c012f",
         intel: "390ddebf3b563787e5521372b3b790995c085aecad1e200a86af009f3be965b0"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
