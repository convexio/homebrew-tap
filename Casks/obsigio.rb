cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.3.0"
  sha256 arm:          "7ec1fc0c6283899bf0d38ad8f8bfb56f5042131bc82d3d484d130d796bae196d",
         intel:        "4e1e87fcc8199f2e23c6d045161479729960c38e5d31fe03447c7bb4ec51fcba",
         arm64_linux:  "197bee7a124082f5c12ab1c5bd7a9081f3e3eb8f932bd4a646de82cde2090e4e",
         x86_64_linux: "6a888abbccfaec2f1e50ab32cab20f8211c0d3ce2d6b9af54cfb26684bb95a1e"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
