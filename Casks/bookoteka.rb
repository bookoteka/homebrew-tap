cask "bookoteka" do
  version "1.1.0"
  sha256 "4dcd3adf570114dcacda252b2ea876533a298f6de08536d12a4b2abccb2626ab"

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

# https://github.com/bookoteka/bookoteka/releases/download/v1.1.0/bookoteka_1.1.0_aarch64.dmg
