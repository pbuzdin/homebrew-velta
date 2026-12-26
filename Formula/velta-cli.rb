class VeltaCli < Formula
  desc "Minimal, secure CLI and TUI for Velta"
  homepage "https://github.com/pbuzdin/velta"
  license "GPL-3.0-only"
  version "1.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pbuzdin/velta/releases/download/cli-v1.0.1/velta-1.0.1-macos-arm64.tar.gz"
      sha256 "5158aa6e4c7ffc029cf7f104b7ebad32ea2a7c6aae4724365f93806bdfbfad39"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/pbuzdin/velta/releases/download/cli-v1.0.1/velta-1.0.1-linux-x86_64.tar.gz"
      sha256 "05aea5e178dbe3fa8438679dad0603d1749bfb2809c1cdc01a21da16e8c73500"
    end
  end

  def install
    bin.install "velta"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/velta --version")
  end
end
