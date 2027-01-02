class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.4.0"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-aarch64-apple-darwin.tar.xz"
      sha256 "ecf403c98ce05da9b8b03796b23f40ff7c41fe1c9e652acaa0b22e00158f5665"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-x86_64-apple-darwin.tar.xz"
      sha256 "7e1a2268fc0afb1c79d1ef6b11f56777c826012fd8578fe6cfdf5c9c3f11fd57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "3c85a5e10b1c98ce13be8c99c8a6e1e30ec00ea4f88e8f217aa15e663c21f831"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.4.0/passage-0.4.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "16a0d00b1d619db04f45a9ed788472bc9ce25b853de8e3116cca2955fcf3c1eb"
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
