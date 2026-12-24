cask "excubio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.0"
  sha256 arm:          "e53f4114925b8e6bed7b370e6ccd1c5486eb5e25585250557cc1e99804579a40",
         intel:        "566ef844190f47544cec13bbb942900c5c88944fd31b2423495021323ef4ad96",
         arm64_linux:  "031f97f7031b303e2357864df6b8e32d4c7463826196c9fa3d550e3fd73a7aec",
         x86_64_linux: "2d3edd6d0628cd2de8b5b44471523ece726fcf42bb045662f9e8b885d851ba7d"

  url "https://dl.excubio.com/excubio/#{version}/excubio-#{version}-#{os}-#{arch}.tar.gz"
  name "excubio"
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"

  binary "excubio"

  zap trash: "~/.config/excubio"
end
