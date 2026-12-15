class Passage < Formula
  desc "Native age-backed password manager with post-quantum remote transfer and QR device pairing"
  homepage "https://github.com/convexio/passage"
  version "0.1.0"
  license "MIT"

  conflicts_with "passage", because: "both install a `passage` binary"

  on_macos do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-aarch64-apple-darwin.tar.xz"
      sha256 "4907a45811fc23f2b486513f188dccdf55b70b2ff79f5450eaeaadf8ea323cc7"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-x86_64-apple-darwin.tar.xz"
      sha256 "490d99fa8988f57881ea9f2827248ce6a65e8cbca6ec7b360a76272f78082e87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b386968032c853bd840c754b7bcd2b1ca7b0fef0684b77dbcef9936f6f60fc09"
    end
    on_intel do
      url "https://github.com/convexio/passage/releases/download/cli-v0.1.0/passage-0.1.0-x86_64-unknown-linux-musl.tar.xz"
      sha256 "fddaf47f5fbb977d08f2a1043fb4faff6163f3c1242881aa03c160c35ffbc921"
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
