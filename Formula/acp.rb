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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.41.0/acp_0.41.0_darwin_arm64.tar.gz"
      sha256 "acfcec8fbd5e818af6795b295aa183187be0ce5be5f7181ad698d0380bed9e0b"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.41.0/acp_0.41.0_darwin_amd64.tar.gz"
      sha256 "fe42b959a435ea00f981c14ff7dc1ba50684e9fda593873f01c6e562bb8383c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.41.0/acp_0.41.0_linux_arm64.tar.gz"
      sha256 "29ab9f601f421eb7fc43240ed18215c06bbd41374a568828146610e71fc27655"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.41.0/acp_0.41.0_linux_amd64.tar.gz"
      sha256 "a54f78702db619e2a46f8fd343fbd4235647b354bad1ad5e3a7ac670f189ad93"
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
