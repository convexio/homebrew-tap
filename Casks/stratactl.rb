cask "stratactl" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1"
  sha256 arm:   "6a57a6e66504515bc601d4925ecdd035575a12ad084a8c4d2c08da1a79602977",
         intel: "d9fbdc6836d7255925478f929a18651ee6626d584b3cdad62213a1ab8f149726"

  url "https://dl.strataplane.com/strataplane/#{version}/stratactl-#{version}-darwin-#{arch}.tar.gz"
  name "stratactl"
  desc "CLI for the Strataplane telemetry agent control plane"
  homepage "https://strataplane.com"

  binary "stratactl"

  zap trash: "~/.config/stratactl"
end
