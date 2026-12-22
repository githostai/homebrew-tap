class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.4.0/githost-runner-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "d09051cc39fef0d21a9b8d291b1f1106113986fd6a07f2c7a5029d20a889e225"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.4.0/githost-runner-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "bb2f70399271d16e5887e3706113c0513ecf5ae42155cb338376dcbd2bb7c205"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.4.0/githost-runner-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de969180d56e082c1f6d80dac2bcf8afd934686c8b2bc974828078949097764f"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.4.0/githost-runner-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "57bd7da173ce186bfd3851b17c585c6cffd95bb19571f5b4045fe8f840349dfe"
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
