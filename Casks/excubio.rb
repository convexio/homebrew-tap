cask "excubio" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.4"
  sha256 arm:          "b2dcde07f635661a756060ab7c82e893481df03b844c3134d09881cdc6e05700",
         intel:        "3e67265f08794a610292a15bbb7b2473f0be68c44289759d51601fd1a1c69d65",
         arm64_linux:  "3caf48cb83c8befa61c2e699b64a9b6879f3b2ae6f76c838d5617faf40f1082f",
         x86_64_linux: "14d6a201ae029dbae0b8dbe73ba5393f4f1dfb8825c09d2e68fbd4a6340eb1db"

  url "https://dl.excubio.com/excubio/#{version}/excubio-#{version}-#{os}-#{arch}.tar.gz"
  name "excubio"
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"

  binary "excubio"

  zap trash: "~/.config/excubio"
end
