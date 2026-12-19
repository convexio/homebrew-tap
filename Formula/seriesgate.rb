class Seriesgate < Formula
  desc "Local-first Prometheus/OTLP metrics proxy and write-gate CLI"
  homepage "https://github.com/convexio/seriesgate"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.1/seriesgate-0.5.1-darwin-arm64.tar.gz"
      sha256 "8aebddc64b86a1ec140ac9892c82ef4c8285f95895f05199d4363381fdad47f7"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.1/seriesgate-0.5.1-darwin-amd64.tar.gz"
      sha256 "6702562e9dd91bf235c153bd140b006d1aceeab8ed17f0190869c8e76dd59fd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.1/seriesgate-0.5.1-linux-arm64.tar.gz"
      sha256 "41f1f1de4c80edf1ffbdc7b5008a381d3be03d7fe5c4d5d0927424a4e1c80c06"
    end
    on_intel do
      url "https://github.com/convexio/seriesgate/releases/download/v0.5.1/seriesgate-0.5.1-linux-amd64.tar.gz"
      sha256 "96fb79047cac2d905f76889727692c79a0908c59903bbf48333cd0d2af8b7b72"
    end
  end

  def install
    bin.install "seriesgate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seriesgate --version")
  end
end
