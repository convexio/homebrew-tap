cask "dirlume" do
  version "0.1.1"
  sha256 "e9e3be945e2429192e62d9aa92e987ea77e74739bc884180e1a8e9c3e375096d"

  url "https://github.com/convexio/dirlume/releases/download/v#{version}/dirlume-#{version}-darwin-arm64.tar.gz"
  name "dirlume"
  desc "Native macOS disk explorer, developer cache recognizer, and Time Machine exclusion auditor CLI"
  homepage "https://github.com/convexio/dirlume"

  depends_on arch: :arm64
  depends_on :macos

  binary "dirlume"
end
