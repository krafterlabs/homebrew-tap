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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.42.0/acp_0.42.0_darwin_arm64.tar.gz"
      sha256 "29f91be7fa207346500ef0f50eaf724e4f4dc883a995390db85d0c55d5fa1fc1"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.42.0/acp_0.42.0_darwin_amd64.tar.gz"
      sha256 "7b797606d3acfa907da446a7fadfc4e892bb1d16ba64ae4064fbfbd3c654752e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.42.0/acp_0.42.0_linux_arm64.tar.gz"
      sha256 "2411e26ed26db0d93bc32cd96c4050189d995057673a6117889e71f97fd8055e"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.42.0/acp_0.42.0_linux_amd64.tar.gz"
      sha256 "d1cc9f605984b4efdfa8ef009f0aa2c18fa8ad87e86ee1b8e5056b2c3384e8de"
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
