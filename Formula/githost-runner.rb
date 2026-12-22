class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.5.0/githost-runner-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8c29dd4c5c7065a8e0138fd4ca797e11053916c124253001903fd66d3517179f"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.5.0/githost-runner-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "002fd6b9785ebdac2aeadf0f51dfee5ad08baf7e9d03987cbd49cbd55f44673a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.5.0/githost-runner-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a55eef85376e5ba39bb212bc71335fd6a7ed2e694bb5eb79a9d8de35b60c6b8"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.5.0/githost-runner-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "03f04767048921dc6a7a075966166b8a165357f20d9a9c2b4c0eb82659a5f612"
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
