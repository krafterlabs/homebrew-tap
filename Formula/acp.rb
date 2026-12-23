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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.2/acp_0.25.2_darwin_arm64.tar.gz"
      sha256 "8f49a21dd6b785a87c6616c13389c0b33a230fd9d72749983084f751f455f297"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.2/acp_0.25.2_darwin_amd64.tar.gz"
      sha256 "cbec5977a42814223ee424652263a8238d9cbc80ec44c9fcf64c8d3634f0baca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.2/acp_0.25.2_linux_arm64.tar.gz"
      sha256 "66383583326f2e9940625c27ed2d440423893bbf8d7df9b725e0773f71b5813e"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.25.2/acp_0.25.2_linux_amd64.tar.gz"
      sha256 "9005a8688af74f5c8d9503335056f5fe62f6283a44ebb52e47ba4a79f37958e4"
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
