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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.0/acp_0.25.0_darwin_arm64.tar.gz"
      sha256 "d44817df434f26863fba32343ebf841ee10c6560b785dd03d1c84eed085ad58d"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.0/acp_0.25.0_darwin_amd64.tar.gz"
      sha256 "bc5ef0a80a38a066fd3474f6f10a8780c54cd8e73814214aeb5d857d0003f595"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.0/acp_0.25.0_linux_arm64.tar.gz"
      sha256 "4b65af314021e14b06793cd5db48d0d82b9d77d278e9fd6dba73f5b9d5d29335"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.0/acp_0.25.0_linux_amd64.tar.gz"
      sha256 "7212bdf591db8e05ac1725979a38705d4e59b746889344106c5095347e6b2adc"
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
