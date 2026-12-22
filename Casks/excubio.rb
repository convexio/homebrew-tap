cask "excubio" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.3"
  sha256 arm:   "4d3fa72655ea7d1737de780614a1546e676969195b50e9164d87e62d2ecaabdf",
         intel: "83a4fcb5f9d773bbdb086435c346880cff1f87194ebcf11c9d49e4ff879440eb"

  url "https://dl.excubio.com/excubio/#{version}/excubio-#{version}-darwin-#{arch}.tar.gz"
  name "excubio"
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"

  binary "excubio"

  zap trash: "~/.config/excubio"
end
