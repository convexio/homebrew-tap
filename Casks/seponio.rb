cask "seponio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.7.0"
  sha256 arm:          "0d4f768d80a6dd2fc3f28ff5a8130338c3474d7a50c9a9497b14280efe333fb9",
         intel:        "af2d96a1923655d4ebcb3d733a4f61d95298823ce4f30ea60b0940b1e1e403cb",
         arm64_linux:  "f294bf17450963e2d5738bf5ad59e7a219f365e7651bf80e30cd72fd7479defb",
         x86_64_linux: "09b74b8f5f42b7b0d30c34319c8cbeb4f8daf098a099d4fa371a771f25cff919"

  url "https://dl.seponio.com/seponio/#{version}/seponio-#{version}-#{os}-#{arch}.tar.gz"
  name "seponio"
  desc "OS-integrated backup, searchable data vault, and Cedar-guarded MCP CLI"
  homepage "https://www.seponio.com"

  binary "seponio"

  zap trash: "~/.config/seponio"
end
