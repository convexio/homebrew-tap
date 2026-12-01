cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0-rc.12"
  sha256 arm:   "67406f6ff502bd4e197b201acd6d06cd99277a6b31eaa3434cedbcac368eec41",
         intel: "9d80db3b5dcc2a00af7564ba4aabbbf632e82fb7df87d46f3c2b30b286f682f0"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
