cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.4.3"
  sha256 arm:          "69e1bafba4bf57b3b1f0e62dbba71506d5ac67492e73ab32ca64a346f524efc8",
         intel:        "9a69ea04b847f010a3f56cd9dcdf209addc529b8506526c0d47de1209f4158eb",
         arm64_linux:  "19bfcfec7a092a0b30498355e005b9080f40327189fc449f22aa7167094bba34",
         x86_64_linux: "41e5086bede6e54463695734a46f833c2e6cd441a5da266507bafc72936e2b18"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
