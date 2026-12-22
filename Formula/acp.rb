# frozen_string_literal: true

class Acp < Formula
  desc "Local control plane for coding agents"
  homepage "https://github.com/krafterlabs/agent-control-plane"
  version "0.22.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v#{version}/acp_#{version}_darwin_arm64.tar.gz"
      sha256 "046fb5b127973262365e81dff48ade8870e916aa56f58ae3820f9e5b1b671eee"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v#{version}/acp_#{version}_darwin_amd64.tar.gz"
      sha256 "aa1c15dae1252c3c7bb917048b90825f9afc913ab129d3f4dc79020f3604bac8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v#{version}/acp_#{version}_linux_arm64.tar.gz"
      sha256 "30f245789a643fdff0ea499d4efd77fdfb6f675d62abf5b1e8bed0cb17c80f4b"
    end
    on_intel do
      url "https://github.com/krafterlabs/agent-control-plane/releases/download/v#{version}/acp_#{version}_linux_amd64.tar.gz"
      sha256 "761eea714f1f127c2096ce2340c5ea71242a09e8afac7d2c3a480a48dc7bf339"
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
