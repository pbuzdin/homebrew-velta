class VeltaCli < Formula
  desc "Minimal, secure CLI and TUI for Velta"
  homepage "https://github.com/pbuzdin/velta"
  version "1.0.3"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pbuzdin/velta/releases/download/cli-v1.0.3/velta-1.0.3-macos-arm64.tar.gz"
      sha256 "d9670e3ee8a80f46002c310ab4e6982af0e22a8b1f9f00ba84ac9c4b0326db39"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pbuzdin/velta/releases/download/cli-v1.0.3/velta-1.0.3-linux-x86_64.tar.gz"
      sha256 "b038ae687f314064b2884f43ebbdfa48dc571f1970e3117aab93cf0ebad9b662"
    end
  end

  def install
    bin.install "velta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velta --version")
  end
end
