class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.7.0/githost-runner-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "f9e208ad5ea038731ac5cce5f4c5ceef7c9000560fd5763b550c900515bff205"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.7.0/githost-runner-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac3454ab9af1d8f8fc85342fcdf28db081fec9dbdf3690f89b31c0613e67d604"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.7.0/githost-runner-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a6412b797e5c99848287a79998958b22651423c61fceb960ded9ef9a638ec931"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.7.0/githost-runner-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e61bfd1d427fcb3d04c0ba697f99ac0cb7d8383d71d683232b105f3a01918262"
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
