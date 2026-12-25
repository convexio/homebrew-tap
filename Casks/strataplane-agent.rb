cask "strataplane-agent" do
  arch arm: "arm64", intel: "amd64"

  version "1.10.0"
  sha256 arm:   "b62a0c3937c6ee0dd25228423ab0f7f9b5262fd1ae6c8a6f81798091b1430e2e",
         intel: "a639bb00130dc2427a5fc62205ece41e789b2fc414a33366ae98cd9a7a9751c5"

  url "https://dl.strataplane.com/strataplane/#{version}/strataplane-agent-#{version}-darwin-#{arch}.tar.gz"
  name "strataplane-agent"
  desc "Synthetic test runner for Strataplane"
  homepage "https://strataplane.com"

  binary "strataplane-agent"
end
