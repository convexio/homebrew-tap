cask "seriesgate" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.6.0"
  sha256 arm:          "bb4f4b9f651a23689db58371bff9bb5e44007d438e051722a6da5ba6b1395e17",
         intel:        "02cf01fee80188e452cedcdf7197c9652915792f80317010d764158cb6e1a5d4",
         arm64_linux:  "fa5a3b9e894f239cb12053f81f72eba84fca9a8977363ad49ef228522d590bb0",
         x86_64_linux: "9cf4c5d727976474a5e5bc9a6a7ef9d9860750784a441cac072d52cee4012b84"

  url "https://github.com/convexio/seriesgate/releases/download/v#{version}/seriesgate-#{version}-#{os}-#{arch}.tar.gz"
  name "seriesgate"
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"

  binary "seriesgate"
end
