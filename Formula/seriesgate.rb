class Seriesgate < Formula
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.7.0/seriesgate-0.7.0-darwin-arm64.tar.gz"
      sha256 "6cad3354c0e9285d1afc06d6997fa9edf8b6ac1aa7449c1f40945ca32b292f94"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.7.0/seriesgate-0.7.0-darwin-amd64.tar.gz"
      sha256 "543f30320be0c4802e3fec11df70389d619671287ab40dbb45ed3b390a4b90ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.7.0/seriesgate-0.7.0-linux-arm64.tar.gz"
      sha256 "af60d161179418ed5a6a98d1c99956ea98c772a13009bf79a61f2cdffcc5ef26"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.7.0/seriesgate-0.7.0-linux-amd64.tar.gz"
      sha256 "213f65b42753e8cd6ef2723a67383911d9a1186b0e9dbb841761e5227d7ee355"
    end
  end

  def install
    bin.install "seriesgate"
    generate_completions_from_executable(bin/"seriesgate", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seriesgate --version")
  end
end
