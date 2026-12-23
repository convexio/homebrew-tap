class Seriesgate < Formula
  desc "Workload-aware Thanos/Prometheus query router, LDAP/OIDC LBAC proxy, and alert backfeed bridge"
  homepage "https://github.com/convexio/seriesgate"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.6.0/seriesgate-0.6.0-darwin-arm64.tar.gz"
      sha256 "bb4f4b9f651a23689db58371bff9bb5e44007d438e051722a6da5ba6b1395e17"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.6.0/seriesgate-0.6.0-darwin-amd64.tar.gz"
      sha256 "02cf01fee80188e452cedcdf7197c9652915792f80317010d764158cb6e1a5d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.6.0/seriesgate-0.6.0-linux-arm64.tar.gz"
      sha256 "fa5a3b9e894f239cb12053f81f72eba84fca9a8977363ad49ef228522d590bb0"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.6.0/seriesgate-0.6.0-linux-amd64.tar.gz"
      sha256 "9cf4c5d727976474a5e5bc9a6a7ef9d9860750784a441cac072d52cee4012b84"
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
