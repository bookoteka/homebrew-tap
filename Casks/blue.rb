cask "bookotekablue" do
  version "1.0.0"
  sha256 "43e7954ca746b4e24d9a0fa703bf492d00f06bc1fa75b21723c08386164518f7"

  url "https://github.com/bookoteka/blue/releases/download/v#{version}/bookotekablue_#{version}_aarch64.dmg"
  name "BookotekaBlue"
  desc "Aplikacja do zarządzania biblioteką i czytelnictwem w wersji rozszerzonej"
  homepage "https://github.com/bookoteka/blue"

  app "BookotekaBlue.app"

  zap trash: [
    "~/Library/Application Support/com.bookoteka.blue",
    "~/Library/Caches/com.bookoteka.blue",
    "~/Library/Saved Application State/com.bookoteka.blue.savedState",
  ]

  caveats do 
    puts <<~EOS
      Ważne (Gatekeeper): Ponieważ aplikacja jest projektem Open Source i nie posiada płatnego certyfikatu Apple Developer ID, macOS domyślnie zablokuje jej pierwsze uruchomienie. Aby odblokować aplikację, wykonaj w terminalu jednorazowe polecenie:

      xattr -cr com.apple.quarantine /Applications/BookotekaBlue.app
      
    EOS
  end
end

# https://github.com/bookoteka/blue/releases/download/v1.0.0/bookotekablue_1.0.0_aarch64.dmg
