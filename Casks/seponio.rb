cask "seponio" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.3"
  sha256 arm:   "69e1bafba4bf57b3b1f0e62dbba71506d5ac67492e73ab32ca64a346f524efc8",
         intel: "9a69ea04b847f010a3f56cd9dcdf209addc529b8506526c0d47de1209f4158eb"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-darwin-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
