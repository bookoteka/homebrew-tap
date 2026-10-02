cask "bookoteka" do
  version "1.0.1"
  sha256 "07be230161de15aead89d956a1314f69d9bd708579db339b3d73d8b15f0cc9de"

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

# https://github.com/bookoteka/bookoteka/releases/download/v1.0.1/bookoteka_1.0.1_aarch64.dmg
