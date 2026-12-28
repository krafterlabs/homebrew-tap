# frozen_string_literal: true

class Acp < Formula
  desc "Local control plane for coding agents"
  homepage "https://github.com/krafterlabs/agent-control-plane"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.47.0/acp_0.47.0_darwin_arm64.tar.gz"
      sha256 "b16b34a7fd789f074b1da6eee70fe427f6abd0ef148389a73c1fcde5d972fb49"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.47.0/acp_0.47.0_darwin_amd64.tar.gz"
      sha256 "d385af659ede1c7227bdcffe3ec9476893ee89c832ae706ec5747fab61edb757"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.47.0/acp_0.47.0_linux_arm64.tar.gz"
      sha256 "ea769336c2208e21a035f92b4a3db18930cf8e6ed15c3a43053a540cbf87fe1f"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.47.0/acp_0.47.0_linux_amd64.tar.gz"
      sha256 "2eaa61a23f2304de4941acc3dc663e5e4cabffb3344a0fb8354cd9023a0ed68f"
    end
  end

  def install
    bin.install "acp"
  end

  def caveats
    <<~EOS
      Finish the setup with:
        acp setup -g
      Upgrade with `brew upgrade acp` or `acp update`, which uses Homebrew.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp version")
  end
end
