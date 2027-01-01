cask "assieme" do
  version "0.10.0"
  sha256 "20a352574a87a206cfa2daccb3f87cc1329f5c72a828b186842e1b134f56a30e"

  url "https://github.com/MoatCast/Assieme/releases/download/v#{version}/Assieme-#{version}.dmg"
  name "Assieme"
  desc "Run a team of Claude Code and Codex agents"
  homepage "https://github.com/MoatCast/Assieme"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Assieme.app"

  uninstall launchctl: "dev.assieme.service",
            quit:      "dev.assieme.app"

  zap trash: [
    "~/.config/assieme-core",
    "~/.local/bin/assieme",
    "~/.local/bin/assieme-core",
    "~/.local/share/assieme-core",
    "~/.local/state/assieme",
    "~/.local/state/assieme-core",
    "~/Library/Caches/dev.assieme.app",
    "~/Library/Preferences/dev.assieme.app.plist",
    "~/Library/WebKit/dev.assieme.app",
  ]
end
