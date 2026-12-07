cask "benek" do
  version "1.0.1"
  sha256 "a651e7f7a45172b99db4684cb6fc07887765c805cd820b86c3fbcd9fdcd05bc7"

  url "https://github.com/Autumnnus/benek/releases/download/v#{version}/Benek-#{version}.dmg"
  name "Benek"
  desc "Notch companion with media, notifications, a shelf and coding-agent approvals"
  homepage "https://github.com/Autumnnus/benek"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Benek.app"

  zap trash: [
    "~/Library/Application Support/Benek",
    "~/Library/Caches/io.github.autumnnus.benek",
    "~/Library/Logs/Benek",
    "~/Library/Preferences/io.github.autumnnus.benek.plist",
  ]
end
