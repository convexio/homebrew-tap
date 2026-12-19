cask "excubioctl" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:   "1a102f812f6cff8f814ca98ae35976c8f67d21c26b5eb865cff52354915de087",
         intel: "66f2a664854b8c5ebf3a3292c988b17a0af827424df3c626ecfa13b25f1586fc"

  url "https://dl.excubio.com/excubio/#{version}/excubioctl-#{version}-darwin-#{arch}.tar.gz"
  name "excubioctl"
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"

  binary "excubioctl"

  zap trash: "~/.config/excubioctl"
end
