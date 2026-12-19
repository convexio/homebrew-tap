class Excubioctl < Formula
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.1/excubioctl-0.1.1-darwin-arm64.tar.gz"
      sha256 "1a102f812f6cff8f814ca98ae35976c8f67d21c26b5eb865cff52354915de087"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.1/excubioctl-0.1.1-darwin-amd64.tar.gz"
      sha256 "66f2a664854b8c5ebf3a3292c988b17a0af827424df3c626ecfa13b25f1586fc"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.1/excubioctl-0.1.1-linux-arm64.tar.gz"
      sha256 "eb3f58a3d801a1bafb759e6e5e61cd3912629916029ef8b1ac4122ba529ecdfe"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.1/excubioctl-0.1.1-linux-amd64.tar.gz"
      sha256 "a9e895635f762ebef762fdc8bdff9379281a00d579f0c48b11f77b591d09fb00"
    end
  end

  def install
    bin.install "excubioctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/excubioctl --version")
  end
end
