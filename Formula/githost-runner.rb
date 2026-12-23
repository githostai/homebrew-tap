class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.8.0/githost-runner-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "3467a853aa26c0787d56217e50d24c700e497ef04e0dd39c01cc99565e56fe9a"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.8.0/githost-runner-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "59568c1e0ceb74beae3a65cb8fd7ba6e060be8914cb19d5167e49bf439e94464"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.8.0/githost-runner-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2d0672f1e4d5bb273b4428fe19bd1a1f14747988f26f9635d5f2f565a33d2f8"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.8.0/githost-runner-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3e4a24a228b1bb2aefcb6140a4844dbe2bd2465b31cb02f846e30e4056c4605b"
    end

    # What Claude Code's sandbox runs on, which keeps each agent to its own files.
    depends_on "bubblewrap"
    depends_on "socat"
  end

  def install
    bin.install "githost-runner"
  end

  def caveats
    <<~EOS
      githost-runner runs githost's agents on this computer, in Claude Code. Claude Code 2.1.348 or later
      has to be installed here, and signed in to your Claude account.
      If this computer isn't on githost yet, make a code at https://githost.ai/settings/runners, then
      in a terminal: githost-runner join <code>
      Before brew uninstall, run githost-runner leave: it takes this computer off githost and saves the
      agents' unpushed work.
    EOS
  end

  test do
    assert_equal "githost-runner #{version}", shell_output("#{bin}/githost-runner --version").strip
  end
end
