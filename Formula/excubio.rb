class Excubio < Formula
  desc "CLI for the Excubio deterministic event correlation and on-call control plane"
  homepage "https://www.excubio.com"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.4/excubio-0.1.4-darwin-arm64.tar.gz"
      sha256 "b2dcde07f635661a756060ab7c82e893481df03b844c3134d09881cdc6e05700"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.4/excubio-0.1.4-darwin-amd64.tar.gz"
      sha256 "3e67265f08794a610292a15bbb7b2473f0be68c44289759d51601fd1a1c69d65"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.excubio.com/excubio/0.1.4/excubio-0.1.4-linux-arm64.tar.gz"
      sha256 "3caf48cb83c8befa61c2e699b64a9b6879f3b2ae6f76c838d5617faf40f1082f"
    end
    on_intel do
      url "https://dl.excubio.com/excubio/0.1.4/excubio-0.1.4-linux-amd64.tar.gz"
      sha256 "14d6a201ae029dbae0b8dbe73ba5393f4f1dfb8825c09d2e68fbd4a6340eb1db"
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
