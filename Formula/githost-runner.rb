class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.0/githost-runner-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "c4bd4be0d59bf09430bec8f97f08ed53b4c4c4216f8907bd893006626d07d3ec"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.0/githost-runner-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "39735efb168bfdb7ec2fbca68d1342186941599acfcf4f38b635512263096e80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.0/githost-runner-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6a2698bf52b0bb551de5a97a6cb93af4190835e1a599ccf065ee5795b91549b"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.2.0/githost-runner-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5bcd96efb54203bfdb09a48de76fbc903a4b14ebe8fa73433c3918441c21f971"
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
