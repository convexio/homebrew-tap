cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0-rc.7"
  sha256 arm:   "dc363b2791411781f68fbab65714ebff3744c3e6f071c4a416fa8bb8538d2b1c",
         intel: "a3515cba30070c06e36a71becca136bbf49b2d6b5b61f86ee87f172ebfe3bd5f"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
