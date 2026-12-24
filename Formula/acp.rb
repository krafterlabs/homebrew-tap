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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.35.0/acp_0.35.0_darwin_arm64.tar.gz"
      sha256 "5a3fb0d67ea87b11fc683aa764d95c23d205456ad8cf4ee70579030e90a2c157"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.35.0/acp_0.35.0_darwin_amd64.tar.gz"
      sha256 "e4c500346105e13ec2739a23621b81a86be9ffe2de8ab8161e6f0a8d3284ee3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.35.0/acp_0.35.0_linux_arm64.tar.gz"
      sha256 "387adf4d001773e50c103a3d945d61917b849dce6562060240d87da28c309692"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.35.0/acp_0.35.0_linux_amd64.tar.gz"
      sha256 "ae8457dea75abc155a7a46f4466c083b99754733d16fc30ff89afbae441d0fdc"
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
