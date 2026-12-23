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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.27.0/acp_0.27.0_darwin_arm64.tar.gz"
      sha256 "4498484d6ec8967cdb6bb7f7856443c7440ad916bc70bd9b720787df6e79b604"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.27.0/acp_0.27.0_darwin_amd64.tar.gz"
      sha256 "009bb92a4ab64fe3001f42846ca6fae3aa7f2d862cd9e9ac308002566d58770e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.27.0/acp_0.27.0_linux_arm64.tar.gz"
      sha256 "2f04fa0d8215a26e2104fb557caecfd2a2d5950cdd470ad593bd7add0880d4f8"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.27.0/acp_0.27.0_linux_amd64.tar.gz"
      sha256 "8f23d8a4f6764272ef960d4fab2383ff367b7b1a5317a9bbb113de42ff39e0cb"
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
