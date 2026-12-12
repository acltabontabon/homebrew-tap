cask "draft-canvas" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "a3bebe17e3e5a2fe5b63f61f08011bb8fdfae447143c0f9dcb7ee8970536bc36",
         intel: "ed24dcec4430113ca03c524677c1f8002b94c233cd803fbd7ecc0a40424ee5a9"

  url "https://github.com/acltabontabon/draft-canvas/releases/download/v#{version}/Draft-Canvas_#{version}_macOS_#{arch}.dmg"
  name "Draft Canvas"
  desc "Draw software architecture and explain how it works"
  homepage "https://draftcanvas.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Draft Canvas.app"

  caveats <<~EOS
    For builds without Apple signing and notarization, open Draft Canvas once, then
    System Settings > Privacy & Security > Open Anyway if prompted.
    Homebrew preserves Gatekeeper checks. Draft Canvas updates itself with signed updates.
    Uninstalling this cask leaves your diagrams, Quick Drafts and recovery data alone.
  EOS
end
