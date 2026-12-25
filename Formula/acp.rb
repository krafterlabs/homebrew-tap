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
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.40.0/acp_0.40.0_darwin_arm64.tar.gz"
      sha256 "3d66dbacd7da8e953395e265978261c508f368355b582eafa566979a08175fc7"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.40.0/acp_0.40.0_darwin_amd64.tar.gz"
      sha256 "792b3e6237ec64075be75a8087da52c9baecc7f46da761fa4bc4a5c0df4940ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.40.0/acp_0.40.0_linux_arm64.tar.gz"
      sha256 "63bbdc338397a163debbe05dfaef1ef38bc9d9df5cc1ee144123368cf45794d7"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v0.40.0/acp_0.40.0_linux_amd64.tar.gz"
      sha256 "cbeecec2e220962a10b8d402c54cf0206b6ef95419c818fba96eceb09a3598e7"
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
