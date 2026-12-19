cask "excubio" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"
  sha256 arm:   "731df4b9d77cd812f2d7bbd1e702dbe5d1fe9ae51b07bd0e530646a4cedcca75",
         intel: "c7edcafb99946be98df3d6cb53ecbdfb49d373b853c8c884ee96c046a878a1fc"

  url "https://dl.excubio.com/excubio/#{version}/excubio-#{version}-darwin-#{arch}.tar.gz"
  name "excubio"
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"

  binary "excubio"

  zap trash: "~/.config/excubio"
end
