cask "seponio" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.1"
  sha256 arm:   "d1cecd238370e3bc13b27a0d99af830ec38a9a6d087a5687e2838b6172fa135e",
         intel: "f8e2afc9f6931e7e2febc3afce0523c7b8d53cc4f35f189a897cddc1938ba716"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-darwin-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
