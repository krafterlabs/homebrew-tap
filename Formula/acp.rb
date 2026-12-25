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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.2/acp_0.39.2_darwin_arm64.tar.gz"
      sha256 "608bc958a2bb3f2a3bc45eeea7f148f6ec4e84bf829e4f8314e80b8a12d77613"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.2/acp_0.39.2_darwin_amd64.tar.gz"
      sha256 "8748fdfaae885b68082c11154412b837762e18370cde2545322fcca7232dd171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.2/acp_0.39.2_linux_arm64.tar.gz"
      sha256 "b3dd8fed90d057ec4052103e2c7824ddefff21255ab3328cbd6928ca68969c29"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.39.2/acp_0.39.2_linux_amd64.tar.gz"
      sha256 "00059a96cfb4c4ba87232a4ddbbe63b1bff4724c26ea8ac0f4eff15f9b1f92ec"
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
