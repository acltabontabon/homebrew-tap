cask "draft-canvas" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  sha256 arm:   "fea3ff4593a7286b34c4c4b545e703fb13098e7d68e2ad75a705efc1017c6f3a",
         intel: "3500e96a6f67edf67776965a555e2fb5d914f75ab5092fa8a4f462dba158efb8"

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
