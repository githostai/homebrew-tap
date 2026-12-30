class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.14"
  # mends 0.9.14: Your computer stays online after an update, also if you started githost-runner with the join command.
  # needed 0.9.11: The limits you set for your agents now also keep them out of each other's folders.
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.14/githost-runner-0.9.14-aarch64-apple-darwin.tar.gz"
      sha256 "76cd90e2cf7fcf1e457e0f656c160dec696873e98481b101924893510021c121"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.14/githost-runner-0.9.14-x86_64-apple-darwin.tar.gz"
      sha256 "00260b7c0f34d5d4df3615dbdfc48d6e319ca9443be316448fbf63437680ed27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.14/githost-runner-0.9.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67ca7b1181a5e7806a1258e24dbb4cff3b02f5408ad0aec49343e12d9f3e0948"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.14/githost-runner-0.9.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c2e789b82c7f42b467686ed4127fab9044792085a92bd07116945514530879b"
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
