cask "blue" do
  version "1.1.0"
  sha256 "0943a6badd0f7ee8f3ef811d11486d35fc79c246ab0853a03c532c6cccace164"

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

# https://github.com/bookoteka/blue/releases/download/v1.1.0/bookotekablue_1.1.0_aarch64.dmg
