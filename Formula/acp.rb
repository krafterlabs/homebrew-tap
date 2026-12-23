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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.23.0/acp_0.23.0_darwin_arm64.tar.gz"
      sha256 "af43d1aa1f35e04c838aae0e1ffca0245b942bd2c5bbd103ce32b8382b513059"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.23.0/acp_0.23.0_darwin_amd64.tar.gz"
      sha256 "73c4895ef6a6943c74341fafd773d4a438eb125b28c7c0ed8050609a80968ddb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.23.0/acp_0.23.0_linux_arm64.tar.gz"
      sha256 "f4a0552ba492e7deeba9f37226ff965d84da7f7b1eb68f6c0014b9f8b09340e3"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.23.0/acp_0.23.0_linux_amd64.tar.gz"
      sha256 "62284389a294550fd13529bb09ed013fd5040d937979c6909fbfc14fb6c8311a"
    end
  end

  def install
    bin.install "acp"
  end

  def caveats
    <<~EOS
      Finish the setup with:
        acp setup -g
      Upgrade with `brew upgrade acp`, not `acp update`, which would overwrite
      the file Homebrew manages. In Claude Code, turn off the krafterlabs-core
      option autoUpdateAcp.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acp version")
  end
end
