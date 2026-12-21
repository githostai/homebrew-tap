class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.1.0/githost-runner-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5a1946e4ad85a6c673ca7447b2b484cb2a742deb8dab89ec43ba804ed657b119"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.1.0/githost-runner-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fdc898e8ff02126f20e75cba1c8dc7c2db63cc19ae74aed741827023751b9821"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.1.0/githost-runner-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fe3ca8741bdafe6e445eed0c209dc312a0c9e91c2781a94eee5b1360f325471"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.1.0/githost-runner-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae82de62a5ce8a37ea70aac5ae7059292eeaa17be44ba501b2f35b4e7e4d1864"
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
      Next, make a code at https://githost.ai/settings/runners, then in a terminal: githost-runner join <code>
      Before brew uninstall, run githost-runner leave: it takes this computer off githost and saves the
      agents' unpushed work.
    EOS
  end

  test do
    assert_equal "githost-runner #{version}", shell_output("#{bin}/githost-runner --version").strip
  end
end
