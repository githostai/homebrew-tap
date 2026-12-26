class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.10/githost-runner-0.9.10-aarch64-apple-darwin.tar.gz"
      sha256 "66151b2ee0eef98595638e1b1a918ed346e21d99ba5eb7f33856af65a7e32aec"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.10/githost-runner-0.9.10-x86_64-apple-darwin.tar.gz"
      sha256 "5cb81218a7f267f05172a7a3805b13b8e4a8a45406213739606fb93810d9a849"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.10/githost-runner-0.9.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35f0161da92575f0522979d7685118835623037e2777b8376739fac0ba3421a2"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.10/githost-runner-0.9.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "48b055a06ee5c196d9d6105802ff6372686296ae063f2922e559d89ad8ab773f"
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
