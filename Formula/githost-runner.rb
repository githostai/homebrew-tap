class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.5/githost-runner-0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "746563273bd45a545540ba62eeb7de6918b338618c490c6c1316bf49fca5fcb4"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.5/githost-runner-0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "d808eb26895143cbec4dc3df56c7abbc8c8d31220ffb1ba07ccb50d282a6b534"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.5/githost-runner-0.9.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "788bf4d79ec35dcb83e1b3560787465d2e9c2e908db247f7137ba9bed94a6740"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.5/githost-runner-0.9.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0489fd34e0c8d4a5b41df1794484044951bc23a18bd277fe71fdcc4595fb3a75"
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
