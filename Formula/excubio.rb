class Excubio < Formula
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://dl.excubio.com/excubio/0.2.0/excubio-0.2.0-darwin-arm64.tar.gz"
      sha256 "e53f4114925b8e6bed7b370e6ccd1c5486eb5e25585250557cc1e99804579a40"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.2.0/excubio-0.2.0-darwin-amd64.tar.gz"
      sha256 "566ef844190f47544cec13bbb942900c5c88944fd31b2423495021323ef4ad96"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.excubio.com/excubio/0.2.0/excubio-0.2.0-linux-arm64.tar.gz"
      sha256 "031f97f7031b303e2357864df6b8e32d4c7463826196c9fa3d550e3fd73a7aec"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.2.0/excubio-0.2.0-linux-amd64.tar.gz"
      sha256 "2d3edd6d0628cd2de8b5b44471523ece726fcf42bb045662f9e8b885d851ba7d"
    end
  end

  def install
    bin.install "excubio"
    generate_completions_from_executable(bin/"excubio", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/excubio --version")
  end
end
