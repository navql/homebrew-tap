cask "navql" do
  version "0.9.11"
  sha256 "693638a2fac15667bbe6962e95054540b86952eb864579c89fc32d310c05fa31"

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
    By installing NavQL you agree to its Terms of Use (https://navql.com/terms.html)
    and Privacy Policy (https://navql.com/privacy.html).
  EOS
end
