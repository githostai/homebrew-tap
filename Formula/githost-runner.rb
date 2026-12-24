class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.0/githost-runner-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "16b6311db5f77a26f92ce4f6fe10c5f01c732a9697d778f15c3ead92ee9d1969"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.0/githost-runner-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "ffa7d785cfae9328899baa8504689fe938599cc0334b78fae9e160914410dccb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.0/githost-runner-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f35926ef0eb21d6ed318d3ace009d46edad793ce5bbae925dcece6fb978bb54b"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.0/githost-runner-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbd479866aec3a377ddec200ce4f77fbe522673eeadb7b0d64702615e963c030"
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
