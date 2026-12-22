class Excubio < Formula
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.3/excubio-0.1.3-darwin-arm64.tar.gz"
      sha256 "4d3fa72655ea7d1737de780614a1546e676969195b50e9164d87e62d2ecaabdf"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.3/excubio-0.1.3-darwin-amd64.tar.gz"
      sha256 "83a4fcb5f9d773bbdb086435c346880cff1f87194ebcf11c9d49e4ff879440eb"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.3/excubio-0.1.3-linux-arm64.tar.gz"
      sha256 "981a72e7aaff7259b5476ae5ee5956749fb137c5080167bfbe9d908a355ceab8"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.3/excubio-0.1.3-linux-amd64.tar.gz"
      sha256 "d4bdcb4989c9c42f6a4f9758a062eeb4e4201b3d835e1871ba6a8a83e7a7bc83"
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
