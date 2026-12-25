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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.3/acp_0.39.3_darwin_arm64.tar.gz"
      sha256 "8207df15ac53e26c0598739ac5b10aa38fb8c82a6ba07d64aae513f024f9d67a"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.3/acp_0.39.3_darwin_amd64.tar.gz"
      sha256 "681d4262c786ecaaff08bbb5c5ab181a3e0a654da5f6ddb5b4307a2c235dd092"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.3/acp_0.39.3_linux_arm64.tar.gz"
      sha256 "a2d5a297272035a3e038eeb87aab2cff6f34a6d68ba97522f0a0207ef1f3913a"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.3/acp_0.39.3_linux_amd64.tar.gz"
      sha256 "c11fa5d76c3f421eed102f16ac6090b7071575c4db3d137c12f27882de9c6c1b"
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
