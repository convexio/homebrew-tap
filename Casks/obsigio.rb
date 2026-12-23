cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.1"
  sha256 arm:          "5a2c71325e742d99492674d3df95be11373bf7d8fe2b53e98d9515cdcfa52151",
         intel:        "676c1e179964f273bedc40768eaa50879af0967e17b156dba4298bf2b13c9681",
         arm64_linux:  "b8fdd4978b012dbf0057ee891450a28569193cb92fed2cadfcdb3a7315edb69a",
         x86_64_linux: "16856209b6d1e70f867568fef933f26b61310848ed9ce120d7409a45a64858cb"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
