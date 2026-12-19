cask "seriesgate" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm:   "8aebddc64b86a1ec140ac9892c82ef4c8285f95895f05199d4363381fdad47f7",
         intel: "6702562e9dd91bf235c153bd140b006d1aceeab8ed17f0190869c8e76dd59fd1"

  url "https://github.com/convexio/seriesgate/releases/download/v#{version}/seriesgate-#{version}-darwin-#{arch}.tar.gz"
  name "seriesgate"
  desc "Local-first Prometheus/OTLP metrics proxy and write-gate CLI"
  homepage "https://github.com/convexio/seriesgate"

  binary "seriesgate"
end
