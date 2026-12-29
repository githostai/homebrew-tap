class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.12"
  # mends 0.9.12: An agent whose start waited an hour or more for your computer is told when you asked, and a comment you write to an agent reaches it whole, up to 4,000 characters.
  # needed 0.9.11: Limits you've set for your agents now also keep them out of each other's folders, and Claude Code's own tools no longer open githost-runner's keys.
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.12/githost-runner-0.9.12-aarch64-apple-darwin.tar.gz"
      sha256 "b3139f7bfc42a1dc35ee33cb817b08a915acc3ae4d6ba14b117d76f211e51d7a"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.12/githost-runner-0.9.12-x86_64-apple-darwin.tar.gz"
      sha256 "13f39ffa38aa07d7c5bb1bfa9ad1e2007c78cffc9d857115ccab140fd7ea19f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.12/githost-runner-0.9.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6cf587a156289aaaa0590c8e8043e87e3947f04b57ac638358670065ad09123d"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.12/githost-runner-0.9.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6e75cbe399d8a4c96cfda709228fa4bb7c777c1db8c90ea46886273e08e266d"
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
