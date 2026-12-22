# frozen_string_literal: true

# Named ox-excali because "0x-excali" is not a valid Ruby class name.
class OxExcali < Formula
  desc "Create, organize, and version your drawings with GitHub sync"
  homepage "https://github.com/krafterlabs/0x-excali"
  version "1.0.4"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/krafterlabs/0x-excali/releases/download/v#{version}/0x-excali-production-linux-amd64-v#{version}.tar.gz"
      sha256 "e3e46bc0806add99ead1d56250cb37001d7bc7c32100ae4e2b31131d941f0949"
    end
  end

  def install
    bin.install "0x-excali"
  end

  def caveats
    <<~EOS
      Needs WebKitGTK and GTK. On Debian or Ubuntu:
        sudo apt-get install -y libwebkit2gtk-4.1-0 libgtk-3-0
      On macOS use the cask: brew install --cask 0x-excali
    EOS
  end

  test do
    assert_predicate bin/"0x-excali", :executable?
  end
end
