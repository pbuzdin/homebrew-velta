cask "velta" do
  version "1.5.17"
  sha256 "f93d84860bdbaa42a361b7acf84c471b4e88ecfef584358fdc381625a11c533d"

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

  # Velta is ad-hoc signed, not notarized: without this, Gatekeeper blocks
  # the first launch of the quarantined download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Velta.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/org.velta",
    "~/Library/Caches/org.velta",
    "~/Library/HTTPStorages/org.velta",
    "~/Library/Logs/org.velta",
    "~/Library/Preferences/org.velta.plist",
    "~/Library/Saved Application State/org.velta.savedState",
    "~/Library/WebKit/org.velta",
  ]

  caveats <<~EOS
    Velta is ad-hoc signed and not notarized yet. This cask clears the
    download quarantine after install, so Velta opens without a Gatekeeper
    prompt. Installed with --quarantine or by hand from the DMG? Run:
      xattr -dr com.apple.quarantine #{appdir}/Velta.app
  EOS
end
