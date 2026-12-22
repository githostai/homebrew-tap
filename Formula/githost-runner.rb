class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.3.0/githost-runner-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "fa1e572ab9b995271ccbeb095854dcf8538949d828cfcab655854cb4d6785cd8"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.3.0/githost-runner-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "18ad06400f445ede7051e968b87afae7b3d25a70e0475361bd2ea8ff566b4a61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.3.0/githost-runner-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca9b76099db20b368dc75f93722285d5dbeca41b6942620bc6cdf2d627414006"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.3.0/githost-runner-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "546aa306975f6ef5713cbfbd96b815b06a3a93b905447c83772b4befed375b32"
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
