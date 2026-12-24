class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.4/githost-runner-0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "68be043356e4145979245f81573965fcf1ef8bb78b4fea03bdf5f62314742852"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.4/githost-runner-0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "cea820987fae744a92f8562b902cd6e9b7b53e9cb6ad759528bdd259d0242ac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.4/githost-runner-0.9.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55c918ef40e92a8b3b6396ff98d86ee84da9c30627c16cd216e1d78de789bf09"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.4/githost-runner-0.9.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "66c908d322a88728dadbf634c5832dc376474ddc288520348c36046e6281ec08"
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
