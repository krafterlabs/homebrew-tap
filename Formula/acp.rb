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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.24.0/acp_0.24.0_darwin_arm64.tar.gz"
      sha256 "52d73c5f55c1310d0fb114a3b23e9a83c6b2bae7b17b4d41ee56120b3c930d74"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.24.0/acp_0.24.0_darwin_amd64.tar.gz"
      sha256 "08a473c16531eef7e00ca12930300a2f5cfec06926b665e2ed7e07c5941378f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.24.0/acp_0.24.0_linux_arm64.tar.gz"
      sha256 "5f207ebcf763ae440a078b4d2a709f12e6e02608be4d936d5a3f862320abcd29"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.24.0/acp_0.24.0_linux_amd64.tar.gz"
      sha256 "50ee9ff9612e4a927876c66d66b6aa400f817873c3abbb61bf4d5a812be94dab"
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
