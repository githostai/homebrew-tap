class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.7/githost-runner-0.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "b073b45f187ad2272c49f0700e8ce75a575b6e56877e3921487c41acea3e10ed"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.7/githost-runner-0.9.7-x86_64-apple-darwin.tar.gz"
      sha256 "82131c938567600c5da09be65d14ca65ba74d35a48eb64d48eb741fb9918d2f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.7/githost-runner-0.9.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "47e8d3d37da117b02fc35a567f912d8f7a8648310dd04684c4538a4dae60cf30"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.7/githost-runner-0.9.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e5ac5f3e0c87584aa374bdd2557fc1977a015ef371af573158b8bc7eaa05f4d1"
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
