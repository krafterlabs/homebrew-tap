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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.36.0/acp_0.36.0_darwin_arm64.tar.gz"
      sha256 "c9cce7fe52175d4b11e4d7925cce13153239eb90eca8c860940f91a3e0429a26"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.36.0/acp_0.36.0_darwin_amd64.tar.gz"
      sha256 "79276d7a802dfb23765b74b1ea146dd1b4dd9d0a7b2f6e0c8714b97fa2f351ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.36.0/acp_0.36.0_linux_arm64.tar.gz"
      sha256 "2fed8bd466b94ca6cbd06183df89a7a012daff7b2452ba655c84d40e06261834"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.36.0/acp_0.36.0_linux_amd64.tar.gz"
      sha256 "cfebd91905392f6788250cc3f9ce2029dd39f52ee66447c6fb8c5e496f5af19c"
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
