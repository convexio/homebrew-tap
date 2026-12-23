cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.2.3"
  sha256 arm:          "03c55dc43e93f52fe15d378f51deded45965185e85966641ff0b01fc0ea3aa08",
         intel:        "9564f90130cef14358ca02c6a4ec11086e3ad11e61bf0752db397cd21e2b2c83",
         arm64_linux:  "f05ca550e29558e45159e10e0a7ce986ff867945e5f61cd8fc25e499dd5b3821",
         x86_64_linux: "dcd9a86c0e0010ee88fe79fc1e078d7f127e0524202d6cb6bbf73d1dd252d494"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
