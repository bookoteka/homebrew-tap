!!!! plik do zaktualizowania
cask "bookotekablue" do
  version "1.0.0"
 ! sha256 "75d3f2daed2dc5218970b918f261290270da15b39fc9b081e5fe2730ae367f5d"

 ! url "https://github.com/bookoteka/bookoteka/releases/download/v#{version}/Bookoteka_#{version}_aarch64.dmg"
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

# ! https://github.com/bookoteka/bookoteka/releases/download/v1.0.3/bookoteka_1.0.3_aarch64.dmg
