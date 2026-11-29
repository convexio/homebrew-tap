class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.1.0"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-aarch64-apple-darwin.tar.xz"
      sha256 "c875c1bce02be8c292b3d5358414a470fac88d0e7f7ca96838b87b55934a11d4"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-x86_64-apple-darwin.tar.xz"
      sha256 "78ca3a1d823c3edd7673f8523c643cc1fe75c2f093b143ec919c285bab007843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7769d6c3b38402d556ee37f4addabf5fbc7bbea5499d5b171470ffb3c8f7d3e4"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "0143ecc4783865debc4eb477c03b01e219b4c8d3f03736913853b6afa00bb30d"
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
