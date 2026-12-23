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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.1/acp_0.25.1_darwin_arm64.tar.gz"
      sha256 "0e2c64af2a05f12359c3a4c3b6ef0aaabeb6986c976761f27c006d609e5827c0"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.1/acp_0.25.1_darwin_amd64.tar.gz"
      sha256 "36afbdc95191dbd235a18ae373f5ae63b97797e1b09b77882d444677ec2c4c36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.1/acp_0.25.1_linux_arm64.tar.gz"
      sha256 "4edb4e9ef545858469f0a2a2112305ec1fe8938bc66160a2bd8c0ff390351c85"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.1/acp_0.25.1_linux_amd64.tar.gz"
      sha256 "41b2c0cf885675f392b73f6b7ec9c6dfacbeb198a3dcf9a23e8c0bf76dd8fc0f"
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
