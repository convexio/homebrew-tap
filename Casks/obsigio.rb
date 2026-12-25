cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.10.0"
  sha256 arm:          "dc8905da3f236d675186d4881e47094d80272091fee3973ef99ee40ef6704a1a",
         intel:        "18793c5dd87ecb113de24dfb3686b939cba4032e7f7b3466702be441dd3f00b4",
         arm64_linux:  "6e4ce84114754b01c7d3813e86edf4f893ef91e61c44e1215d39ec93f66b3faf",
         x86_64_linux: "2b4aee67934099f45cc849a22fa85b3f68973a15c4d4ab0d5433bd49c162a6fb"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
