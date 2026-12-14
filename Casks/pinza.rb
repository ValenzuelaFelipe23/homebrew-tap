# Receta de Homebrew para Pinza. La completa y publica el workflow
# .github/workflows/pinza-release.yml en el repo valenzuelafelipe23/homebrew-tap.
cask "pinza" do
  version "0.1.2"
  sha256 "cae55890532c2f597289aafa1f6d8ef7534c6a22196570db433ec7de33cb4fae"

  url "https://github.com/valenzuelafelipe23/homebrew-tap/releases/download/pinza-v#{version}/Pinza.zip"
  name "Pinza"
  desc "Portapapeles y capturas de pantalla en el notch del Mac"
  homepage "https://github.com/valenzuelafelipe23/homebrew-tap"

  depends_on macos: ">= :sonoma"

  app "Pinza.app"

  # La app no está notarizada por Apple: se quita la marca de cuarentena para
  # que abra sin el aviso de "desarrollador no verificado".
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pinza.app"]
  end

  uninstall quit: "dev.ownmacapps.pinza"

  zap trash: [
    "~/Library/Application Support/Pinza",
    "~/Library/Preferences/dev.ownmacapps.pinza.plist",
  ]
end
