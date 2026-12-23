cask "excubio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.3"
  sha256 arm:          "4d3fa72655ea7d1737de780614a1546e676969195b50e9164d87e62d2ecaabdf",
         intel:        "83a4fcb5f9d773bbdb086435c346880cff1f87194ebcf11c9d49e4ff879440eb",
         arm64_linux:  "981a72e7aaff7259b5476ae5ee5956749fb137c5080167bfbe9d908a355ceab8",
         x86_64_linux: "d4bdcb4989c9c42f6a4f9758a062eeb4e4201b3d835e1871ba6a8a83e7a7bc83"

  url "https://dl.excubio.com/excubio/#{version}/excubio-#{version}-#{os}-#{arch}.tar.gz"
  name "excubio"
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"

  binary "excubio"

  zap trash: "~/.config/excubio"
end
