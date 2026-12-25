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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.4/acp_0.39.4_darwin_arm64.tar.gz"
      sha256 "2790aaf379a956c618e49e92cdbbb4de2c8d98a1735b47e78cb361296a8833ec"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.4/acp_0.39.4_darwin_amd64.tar.gz"
      sha256 "b3e4b2ba1d7f6114768084263c2f9a0495544f9bc821d74fe5fb338073297ad1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.4/acp_0.39.4_linux_arm64.tar.gz"
      sha256 "71454f863ab2040be15ddcd5668ba2a9b174654e6e16f7581cf85fdc837eeb9b"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.4/acp_0.39.4_linux_amd64.tar.gz"
      sha256 "2d889b4be4ce83692cb0aaeb30db78d048c6c5f891d6a32f1e7f01fff50112b1"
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
