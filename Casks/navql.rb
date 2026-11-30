cask "navql" do
  version "0.9.0"
  sha256 "d2af3f0b062f94596c35cdc8f604deb793e5bbb444d05f99753884ba1649a1a3"

  url "https://github.com/navql/releases/releases/download/v#{version}/NavQL-#{version}-universal.dmg",
      verified: "github.com/navql/releases/"
  name "NavQL"
  desc "Database client for PostgreSQL, MySQL, SQL Server, MongoDB, Redis and SQLite"
  homepage "https://navql.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "NavQL.app"

  zap trash: [
    "~/Library/Application Support/com.navql.desktop",
    "~/Library/Application Support/NavQL",
    "~/Library/Caches/com.navql.desktop",
    "~/Library/Caches/com.navql.desktop.ShipIt",
    "~/Library/Logs/NavQL",
    "~/Library/Preferences/com.navql.desktop.plist",
    "~/Library/Saved Application State/com.navql.desktop.savedState",
  ]

  caveats <<~EOS
    NavQL is not notarized by Apple yet. The first time, try to open it, then go to
    System Settings → Privacy & Security and click "Open Anyway".
    By installing NavQL you agree to its Terms of Use (https://navql.com/terms.html)
    and Privacy Policy (https://navql.com/privacy.html).
  EOS
end
