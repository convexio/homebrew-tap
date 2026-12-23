cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.1"
  sha256 arm:          "b5ce96351a08f1e484b092817da4ba9961f149164ce53b3c0ac816717bc633ac",
         intel:        "16d30434a1a632be9a99ae9443de984c35885d9557f85d68c84e0ea18b76ef11",
         arm64_linux:  "80f5990f36feabd8383beb710c979cbcb1ce403374f5dc01fa86c81e229f1869",
         x86_64_linux: "a9ee77e40ffe8d991ed727b57685845dc46b1144da7183002750564078b2684c"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
