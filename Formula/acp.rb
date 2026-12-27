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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.46.0/acp_0.46.0_darwin_arm64.tar.gz"
      sha256 "b365f5455a39f55e6607bc4f3f8d53845bde9cd9a17c4e3ecd97c7f9dd94b47f"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.46.0/acp_0.46.0_darwin_amd64.tar.gz"
      sha256 "a2199910f5a37f0a0b01c02d8b3184a99992bece9d39ce75f644c7fa85e0f6a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.46.0/acp_0.46.0_linux_arm64.tar.gz"
      sha256 "30bc84580717a6567fb192a18e2d4d201eedf135d59b4e7a2a14ed72ea81f246"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.46.0/acp_0.46.0_linux_amd64.tar.gz"
      sha256 "18d46d2059484655d44247cb357ba1efd7370051d1dbc13661a018012545c051"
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
