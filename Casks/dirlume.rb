cask "dirlume" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "5e7ef0675c67f7c26612a04b68f114c7b6d9f3ec8aecde8e418963fa55e3e526"

  url "https://github.com/convexio/dirlume/releases/download/v#{version}/dirlume-#{version}-darwin-arm64.tar.gz"
  name "dirlume"
  desc "Native macOS disk explorer, developer cache recognizer, and Time Machine exclusion auditor CLI"
  homepage "https://github.com/convexio/dirlume"

  binary "dirlume"
end
