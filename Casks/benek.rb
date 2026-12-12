cask "benek" do
  version "1.0.2"
  sha256 "369da8abeaf39cdff56bab993967e1a322c3c720c7d48db37f3d6794e301ac2c"

  url "https://github.com/Autumnnus/benek/releases/download/v#{version}/Benek-#{version}.dmg"
  name "Benek"
  desc "Notch companion with media, notifications, a shelf and coding-agent approvals"
  homepage "https://github.com/Autumnnus/benek"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Benek updates itself (Sparkle); brew upgrade leaves it alone unless --greedy is given.
  auto_updates true
  depends_on macos: :sequoia

  app "Benek.app"

  zap trash: [
    "~/Library/Application Support/Benek",
    "~/Library/Caches/io.github.autumnnus.benek",
    "~/Library/Logs/Benek",
    "~/Library/Preferences/io.github.autumnnus.benek.plist",
  ]
end
