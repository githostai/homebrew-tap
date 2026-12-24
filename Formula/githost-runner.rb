class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.3/githost-runner-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "834bfa5d868bca99e7feeee6ba8da93cf6b7114a3058573b4cc71647531157cb"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.3/githost-runner-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "ab7d71ae71f6dde6113056ce1a89c382993601c915be063a9c190a2dc2d83f93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.3/githost-runner-0.9.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3a318f6a86b865f42739b812c1b3e003df94999d2cddcd697d03a37fa52d0c09"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.3/githost-runner-0.9.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e08fc056f6fd8936d56e909e88706eadf00324af3350fd700a088bfa7acd862f"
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
