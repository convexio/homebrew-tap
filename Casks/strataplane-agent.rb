cask "strataplane-agent" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.0"
  sha256 arm:   "ad92333d8b71ad9e48fb4256508c9c3958f5eb7bef9e7914f129607e6b1b978c",
         intel: "1d2e6ed4e9b3438a38c51933f80630d836f9a2dcdd7482132ca21c3879f7ad22"

  url "https://dl.strataplane.com/strataplane/#{version}/strataplane-agent-#{version}-darwin-#{arch}.tar.gz"
  name "strataplane-agent"
  desc "Synthetic test runner for Strataplane"
  homepage "https://strataplane.com"

  binary "strataplane-agent"
end
