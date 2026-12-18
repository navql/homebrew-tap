cask "navql" do
  version "0.9.5"
  sha256 "f2d3e1836139119320194b2be3c220bc883569ca0685a14166e144ac9c172a36"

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

  # NavQL is not notarized by Apple: Homebrew has already checked the download's sha256, so take off the
  # quarantine it adds, and macOS opens the app without the "Apple could not verify" prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/NavQL.app"],
        writable_paths: ["NavQL.app"],
        writable_base:  :appdir
  end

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
