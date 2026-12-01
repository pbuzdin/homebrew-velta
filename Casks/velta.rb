cask "velta" do
  version "1.5.8"
  sha256 "1f74c4945dbb5f8a392ed95dc3b49a2d83c75a6f9e538cf993b0c9e157e7f573"

  url "https://github.com/pbuzdin/velta/releases/download/v#{version}/Velta_#{version}_universal.dmg"
  name "Velta"
  desc "Delta Chat client for private chatmail messaging"
  homepage "https://velta.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Velta.app"

  zap trash: [
    "~/Library/Application Support/org.velta",
    "~/Library/Caches/org.velta",
    "~/Library/HTTPStorages/org.velta",
    "~/Library/Logs/org.velta",
    "~/Library/Preferences/org.velta.plist",
    "~/Library/Saved Application State/org.velta.savedState",
    "~/Library/WebKit/org.velta",
  ]

  # Velta is ad-hoc signed, not notarized: without this, Gatekeeper blocks
  # the first launch of a quarantined download.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Velta.app"],
                   sudo: false
  end

  caveats <<~EOS
    Velta is ad-hoc signed and not notarized yet. This cask clears the
    download quarantine after install, so Velta opens without a Gatekeeper
    prompt. Installed with --quarantine or by hand from the DMG? Run:
      xattr -dr com.apple.quarantine #{appdir}/Velta.app
  EOS
end
