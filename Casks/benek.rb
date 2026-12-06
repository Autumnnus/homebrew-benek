cask "benek" do
  version "1.0.0"
  sha256 "e197070050da7cc70bbfb380a3f0435526e840d052bc0278fbc47acef98db016"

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
