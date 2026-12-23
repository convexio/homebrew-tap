cask "seriesgate" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.5.2"
  sha256 arm:          "a498cf68e887b83a2f666ac2f72d82d4395ce3ff1f2f72e260a07d751c382f8d",
         intel:        "b53b5488ff90e200faab9aa13dc8943e43f77750e0526e8a6797e2b921359497",
         arm64_linux:  "52a2f98277fa17c7a441b71a0ab882ac684c1630f3d9c668874c9c1e152e510a",
         x86_64_linux: "dfd09942339ff75583bc56157a5b42dc9aa5e5646b1baecb2f778bcd146060ec"

  url "https://github.com/convexio/seriesgate/releases/download/v#{version}/seriesgate-#{version}-#{os}-#{arch}.tar.gz"
  name "seriesgate"
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"

  binary "seriesgate"
end
