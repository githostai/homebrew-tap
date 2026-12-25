class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.6/githost-runner-0.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "599429c1fd9296fbf8a7efdeb2f404829b718d0dea1905c270175e3550e6c247"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.6/githost-runner-0.9.6-x86_64-apple-darwin.tar.gz"
      sha256 "51f4a706041efc922aa7a5d91b16e96c328ddd02cfacd4012d682ec26806eb64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.6/githost-runner-0.9.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a036ffbd5dc5ccaa89823ed576a472eb00ad422b74b59915b99a3574a77f7380"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.6/githost-runner-0.9.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a17421064f8440c5e290454439abcc35dae32b21a884952486f0ff5742e7575d"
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
