cask "bookoteka" do
  version "1.0.2"
  sha256 "27f58803530683a8a17b308a3f3e49cfa5387ff319d2ba60a9d2a93778ad1991"

  url "https://github.com/bookoteka/bookoteka/releases/download/v#{version}/Bookoteka_#{version}_aarch64.dmg"
  name "Bookoteka"
  desc "Aplikacja do zarządzania biblioteką i czytelnictwem"
  homepage "https://github.com/bookoteka/bookoteka"

  app "Bookoteka.app"

  zap trash: [
    "~/Library/Application Support/com.bookoteka.dev",
    "~/Library/Caches/com.bookoteka.dev",
    "~/Library/Saved Application State/com.bookoteka.dev.savedState",
  ]
end

# https://github.com/bookoteka/bookoteka/releases/download/v1.0.2/bookoteka_1.0.2_aarch64.dmg
