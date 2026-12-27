class Excubio < Formula
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://dl.excubio.com/excubio/0.3.0/excubio-0.3.0-darwin-arm64.tar.gz"
      sha256 "30892ce98d6d776d614f91b11ff09e88006e82af16a8443626db31bf8e78afcf"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.3.0/excubio-0.3.0-darwin-amd64.tar.gz"
      sha256 "e1912b9aad976c35b40394f089c06ce8c09ad10963feb567427cd0ceccc3c9c8"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.excubio.com/excubio/0.3.0/excubio-0.3.0-linux-arm64.tar.gz"
      sha256 "e4153ed99e80499daaa2ac547dc16785447e9d8e5c292236257901704805edc4"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.3.0/excubio-0.3.0-linux-amd64.tar.gz"
      sha256 "37ed47cd3bc614fb9dbef6a33824f37284a4ebcfe796458d66a2635bec5ce139"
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
