cask "seriesgate" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.2"
  sha256 arm:   "a498cf68e887b83a2f666ac2f72d82d4395ce3ff1f2f72e260a07d751c382f8d",
         intel: "b53b5488ff90e200faab9aa13dc8943e43f77750e0526e8a6797e2b921359497"

  url "https://github.com/convexio/seriesgate/releases/download/v#{version}/seriesgate-#{version}-darwin-#{arch}.tar.gz"
  name "seriesgate"
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"

  binary "seriesgate"
end
