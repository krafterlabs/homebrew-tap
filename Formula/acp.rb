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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.44.0/acp_0.44.0_darwin_arm64.tar.gz"
      sha256 "255587de86230d60a0c6eb4c468dad88432942343399dc6e3caafde0310cba25"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.44.0/acp_0.44.0_darwin_amd64.tar.gz"
      sha256 "5630f40ca3328c33b6839279f3c4b5dc47860755cd2c9b14a5dddcfd86294be2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.44.0/acp_0.44.0_linux_arm64.tar.gz"
      sha256 "8b786f849d7cd0f2f674aa1a872d6657d06978a8ef90e4beabff5f1f15709a9a"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.44.0/acp_0.44.0_linux_amd64.tar.gz"
      sha256 "5b8f80b4a4b64893da3d9ab1551f7047d0fad601cd7ffe148bcdeb445b6a7f63"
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
