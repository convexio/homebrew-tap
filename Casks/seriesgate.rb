cask "seriesgate" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.7.0"
  sha256 arm:          "6cad3354c0e9285d1afc06d6997fa9edf8b6ac1aa7449c1f40945ca32b292f94",
         intel:        "543f30320be0c4802e3fec11df70389d619671287ab40dbb45ed3b390a4b90ba",
         arm64_linux:  "af60d161179418ed5a6a98d1c99956ea98c772a13009bf79a61f2cdffcc5ef26",
         x86_64_linux: "213f65b42753e8cd6ef2723a67383911d9a1186b0e9dbb841761e5227d7ee355"

  url "https://github.com/convexio/seriesgate/releases/download/v#{version}/seriesgate-#{version}-#{os}-#{arch}.tar.gz"
  name "seriesgate"
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"

  binary "seriesgate"
end
