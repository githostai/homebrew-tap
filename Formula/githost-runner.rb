class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.1/githost-runner-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "db7684c16ed8cb6f3d6967d8327968190c1e5913160569c0f4997ac0753aef79"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.1/githost-runner-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "8f31c5e18be69a4df29a59282e41413cbe27b6e3858d9c1ac422a5befdf24144"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.1/githost-runner-0.9.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b1ff0febfd4f96d2c9adefe939267dd139a510be111e1e12a77dae04b0c644e2"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.1/githost-runner-0.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ed38644b3bdee2b2dff8efbf90dc664e2e10167fb341def53f2a33b23b5b9dc"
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
