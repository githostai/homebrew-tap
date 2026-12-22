class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.1/githost-runner-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "d8e5fd06d9dc7693df8886a8518e4ab37967948180993fe6bab14fe672068c70"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.1/githost-runner-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "a5583f50b10400459e2e06a9c0c515c90718a101f3323d8718529968940d4914"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.1/githost-runner-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab333b0409e155390e3174fd0e9a3c3425109e31acd38cf61ea1668937884bec"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.1/githost-runner-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af034c073cc57d7bcd465796695b5746850dcc6587490838752f5e3b496bcf56"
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
      Next, make a code at https://githost.ai/settings/runners, then in a terminal: githost-runner join <code>
      Before brew uninstall, run githost-runner leave: it takes this computer off githost and saves the
      agents' unpushed work.
    EOS
  end

  test do
    assert_equal "githost-runner #{version}", shell_output("#{bin}/githost-runner --version").strip
  end
end
