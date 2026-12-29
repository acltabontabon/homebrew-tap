cask "draft-canvas" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "faaa3bf7e0a841b16e34d1abd5f79cd74538cbb65c2e1e5521c477f8f569f714",
         intel: "c1a4631f41fd84164b5d551c2b42cca939c6c087ef903fee50b3b75a612c8aed"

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
