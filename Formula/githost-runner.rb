class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.6.0/githost-runner-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "433992a9d63142b11f790d3bb16595198540977509ec54b115517d96cb9f9341"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.6.0/githost-runner-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f6fc4f352f6ba7bfff8745b671141d6e68422cb442fc386cfb20cefa3cf6b6b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.6.0/githost-runner-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9afe7fb328765776d7fc3e343a5a7d87c6bf6623a7b9a7d2782cb337dac668be"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.6.0/githost-runner-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b94b3fdbc92612dd288159485be96b619279607d23742e2c36b915f6e3870632"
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
