class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.2/githost-runner-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "815f499732f7b3bcbb58483e98d38984531a1c1982b5c56b7c3b41c2b5904860"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.2/githost-runner-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "f3dc4bebf2940dec10adbb64b488a5cac2fe154e5687bd7be680e708cb84a00f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.2/githost-runner-0.9.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ebe293de2684a4ed512fd14b5ea775ac4e5a67877b2f7c26ac330e63ea56c81f"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.2/githost-runner-0.9.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b67ce0e0632a88f13e2726d3d52527b7f1ff56000969a90a606433e90ac8ee70"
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
