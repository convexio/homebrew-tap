class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.3.0"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-aarch64-apple-darwin.tar.xz"
      sha256 "5d378f8e03934000d06d008d2be5097f725a70dec1f19dfe034eff3c84abaf77"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-x86_64-apple-darwin.tar.xz"
      sha256 "346351eeea1d38142c1cdb80db67fc3e3ff44251c236e6b922646811c76e5a65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "258fc75acc40763781193f85242c51bf57431b2a29d876d1ddee4a70d7473c53"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.3.0/passage-0.3.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "93ffdaef2d43b5210feb59f7342004cd96be975b1ed587b78ebf095bbc39ac5a"
    end
  end

  def install
    bin.install "passage"
    generate_completions_from_executable(bin/"passage", "completions")
    man_dir = buildpath/"man"
    system bin/"passage", "mangen", man_dir
    man1.install Dir[man_dir/"*.1"]
  end

  test do
    ENV["PASSAGE_DIR"] = testpath/"store"
    ENV["PASSAGE_IDENTITIES_FILE"] = testpath/"identities"
    system bin/"passage", "init", "--no-git"
    pipe_output("#{bin}/passage insert --multiline Email/test", "hunter2\n", 0)
    assert_path_exists testpath/"store/Email/test.age"
    assert_equal "hunter2", shell_output("#{bin}/passage show Email/test").chomp
  end
end
