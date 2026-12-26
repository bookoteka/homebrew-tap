cask "bookoteka" do
  version "1.0.4"
  sha256 "4ac324851e1ccee28b5c1fedab294d3a490f07a7306c9788de4eeeaa81140196"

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

# https://github.com/bookoteka/bookoteka/releases/download/v1.0.4/bookoteka_1.0.4_aarch64.dmg
