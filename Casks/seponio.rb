cask "seponio" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.2"
  sha256 arm:   "69501b4054cc6274213029d16e01f20b111632343d43b044fd2b0347473a80f5",
         intel: "41d6798280d54e1280058f40e044d7288b9d344e0608a99fd63839d8838abc40"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-darwin-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
