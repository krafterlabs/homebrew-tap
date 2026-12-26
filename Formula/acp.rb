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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.45.0/acp_0.45.0_darwin_arm64.tar.gz"
      sha256 "cc325b1615ac2643393820af162ab188115b1d5f935c63aca13b823258a7da29"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.45.0/acp_0.45.0_darwin_amd64.tar.gz"
      sha256 "856e5228b9e6d3dc9689b3e6782e7b2f1d5c2f208edf35c37f0e8cdd293c5ecb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.45.0/acp_0.45.0_linux_arm64.tar.gz"
      sha256 "0e1b9fc15333ebb0cedac43940ca41c75e53df6c0ba7874990ae8b2a2c2ee8cd"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.45.0/acp_0.45.0_linux_amd64.tar.gz"
      sha256 "d75eebaab81f5ccc9c8a88322678249127361c51817dcb0b0b3fb4a40a22731c"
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
