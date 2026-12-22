class Seriesgate < Formula
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"
  version "0.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.2/seriesgate-0.5.2-darwin-arm64.tar.gz"
      sha256 "a498cf68e887b83a2f666ac2f72d82d4395ce3ff1f2f72e260a07d751c382f8d"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.2/seriesgate-0.5.2-darwin-amd64.tar.gz"
      sha256 "b53b5488ff90e200faab9aa13dc8943e43f77750e0526e8a6797e2b921359497"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.2/seriesgate-0.5.2-linux-arm64.tar.gz"
      sha256 "52a2f98277fa17c7a441b71a0ab882ac684c1630f3d9c668874c9c1e152e510a"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.2/seriesgate-0.5.2-linux-amd64.tar.gz"
      sha256 "dfd09942339ff75583bc56157a5b42dc9aa5e5646b1baecb2f778bcd146060ec"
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
