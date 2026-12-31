cask "scuttle" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.0"
  sha256 arm:   "d7e1e3d3768fddf9845e62b96fcaf75258c9681d56e5fa6801eac9515ec0db38",
         intel: "79fc74683cb0a03c2e3fc573c1e541e3908ba120a5810706494b232a2d5cb5e3"

  url "https://github.com/acltabontabon/scuttle/releases/download/v#{version}/Scuttle-#{version}-macos-#{arch}.dmg"
  name "Scuttle"
  desc "Find scattered files, organize them, and review cleanup with a way back"
  homepage "https://scuttle.aclt.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Scuttle.app"

  caveats <<~EOS
    Scuttle is ad-hoc signed and not notarized by Apple. Open Scuttle once, then
    System Settings > Privacy & Security > Open Anyway if prompted.
    Homebrew preserves Gatekeeper checks. Scuttle updates itself with signed updates.
    Uninstalling this cask leaves your drawer, organization history and settings alone.
  EOS
end
