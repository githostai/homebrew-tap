class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.13"
  # mends 0.9.13: You can update githost-runner from your computer's page on githost.
  # needed 0.9.11: The limits you set for your agents now also keep them out of each other's folders.
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.13/githost-runner-0.9.13-aarch64-apple-darwin.tar.gz"
      sha256 "266c591f87e666d278fab2bf28f2153d7fb3264a5de6f7621f7fb267811abc9f"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.13/githost-runner-0.9.13-x86_64-apple-darwin.tar.gz"
      sha256 "f29acfde78204938c37013c6d676214f5318c406b3aebee1300d39aafe04e550"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.13/githost-runner-0.9.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "13e35a588a20e7378f1926476afbbceba501237eb79197902991593c82f0e677"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.13/githost-runner-0.9.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d007a63e2232c5ef058f3f7f04368d868538ae8a7bc7a7e19fe685c0454bc8d0"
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
