cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.0"
  sha256 arm:          "1240e8f4f02f4f1d7de7bbf330ddee570f6c9729507ec7822853479b83bffd74",
         intel:        "15bcb9c0d2a85fe78d30aea43744be93437cbc512ec981e9d1afac1e0e819448",
         arm64_linux:  "6332078ef2359b18fe87030846ff2a619e1aa0ea7b20f0d45581da389cd43e94",
         x86_64_linux: "77b94bce8b7d872bc827c45afff81215fcfb87d443ac527c2bfd00188ad712d1"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
