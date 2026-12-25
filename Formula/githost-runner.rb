class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.8/githost-runner-0.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "2deafcb843a4175306efa34d0c5e830b88a88f539be30b55e2ab904994389d34"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.8/githost-runner-0.9.8-x86_64-apple-darwin.tar.gz"
      sha256 "c5401b1f4255d1f95d74144396c0c02e8cb508afce7074559deae3f0dfb38b11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.8/githost-runner-0.9.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de56ab3630b4962542cfa98255964c84550e8b006b1846d06330848fb1b14825"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.8/githost-runner-0.9.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9468fd87de8bd20ee1eaea38f4b56a495951dbd7567e73075a6b95ee2a03789"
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
