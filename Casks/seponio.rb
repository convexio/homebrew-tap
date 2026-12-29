cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.9.1"
  sha256 arm:          "e0bd73aaa6c758c608948618f3a008cdf04e64e9c508d3a9719b6a04619f4fdf",
         intel:        "0c28eb19c80d8d63cfd9593aa3b2f01bce7d5524b5826016567d9a016e3da924",
         arm64_linux:  "366085034905d1b55d169e5b8378702c877b7ed45a11c5b1e401b98e273ca188",
         x86_64_linux: "c1c53e7d951a36af9db4b808c20dac5aa8c0040ddcbc47d1033029569d33f360"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
