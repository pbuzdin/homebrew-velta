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

  caveats <<~EOS
    Velta is ad-hoc signed and not notarized yet, so macOS blocks the first
    launch ("Apple could not verify..."). Approve it once: try to open Velta,
    then click "Open Anyway" in System Settings > Privacy & Security.
    Or clear the download quarantine in Terminal:
      xattr -dr com.apple.quarantine #{appdir}/Velta.app
    Velta updates itself in place after that.
  EOS
end
