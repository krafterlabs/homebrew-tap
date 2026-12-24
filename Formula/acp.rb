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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.32.1/acp_0.32.1_darwin_arm64.tar.gz"
      sha256 "19c10b965bb5af0285bb0f954fe08c61c3dd2f8ae529c52ad82184f37acc67ea"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.32.1/acp_0.32.1_darwin_amd64.tar.gz"
      sha256 "c2611457a11f33d86d6d10cc4aaa452148af1df7c82b6c24bf1e56ac9caea946"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.32.1/acp_0.32.1_linux_arm64.tar.gz"
      sha256 "e7d632a7c127adb24cc6090d790ce1d403bcd6e8c3f555178f4754ea9053f8d9"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.32.1/acp_0.32.1_linux_amd64.tar.gz"
      sha256 "679a480f201c436eaa1d088e6d0f24594e0f35f7c88f2c37624a02d85cd74822"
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
