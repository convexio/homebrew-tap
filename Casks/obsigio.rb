cask "obsigio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.3.1"
  sha256 arm:          "29e767a163d4875a5096f6df99bd2868b46cdbe7aebd42a7982b79aac27ce4db",
         intel:        "8153aaef4f8b6811033305cd06c86b3332d1ebcb74d987bcbf5aa821be40cef6",
         arm64_linux:  "5edbbc12063b531f0aeeb1563f98e9b1da25884f5047e60e5a5661f63387e4c2",
         x86_64_linux: "1afb5acc8d96b0497575b71b66516711a5747f39a4c930c29e283d1a03182317"

  url "https://dl.obsigio.com/obsigio/#{version}/obsigio-#{version}-#{os}-#{arch}.tar.gz"
  name "obsigio"
  desc "CLI for the Obsigio zero-trust enterprise agentic control plane"
  homepage "https://www.obsigio.com"

  binary "obsigio"

  zap trash: "~/.config/obsigio"
end
