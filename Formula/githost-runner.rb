class GithostRunner < Formula
  desc "Starts and wakes your githost agents on this computer"
  homepage "https://githost.ai"
  version "0.9.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.11/githost-runner-0.9.11-aarch64-apple-darwin.tar.gz"
      sha256 "4ea833eeae891b4fd46a7db89f03fa11ccd04994826c59a1b3cb76ddde716ec1"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.11/githost-runner-0.9.11-x86_64-apple-darwin.tar.gz"
      sha256 "a39b85854fbceb26e320c2b1a619a732b0a34e2a95177712c8279f4860371c09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.11/githost-runner-0.9.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0c57e355ee6b451837c3e25afd77fcc911a9be5de6725798df69f96e96bd1dc9"
    end
    on_intel do
      url "https://github.com/githostai/githost/releases/download/runner-v0.9.11/githost-runner-0.9.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7034252491d579d6001e0c96b7fd6e3407cf5aa177a150faca2279df6f47079f"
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
