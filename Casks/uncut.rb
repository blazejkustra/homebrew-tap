cask "uncut" do
  version "0.1.1"
  sha256 "03e3f9e8d5b17f23f97f09db50762ca7607743ccb052fd0d062637379afd772e"

  url "https://github.com/blazejkustra/uncut/releases/download/v#{version}/Uncut-#{version}-arm64-mac.zip"
  name "Uncut"
  desc "AI-first video editor that works with Claude Code"
  homepage "https://uncut.video/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Uncut.app"

  zap trash: [
    "~/Library/Application Support/Uncut",
    "~/Library/Caches/com.blazejkustra.uncut",
    "~/Library/HTTPStorages/com.blazejkustra.uncut",
    "~/Library/Preferences/com.blazejkustra.uncut.plist",
    "~/Library/Saved Application State/com.blazejkustra.uncut.savedState",
  ]
end
