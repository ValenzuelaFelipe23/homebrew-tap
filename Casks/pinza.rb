# Receta de Homebrew para Pinza. La completa y publica el workflow
# .github/workflows/pinza-release.yml en el repo valenzuelafelipe23/homebrew-tap.
cask "pinza" do
  version "0.1.1"
  sha256 "917d05fc0825370c466e6ccfcb2bc87dd6c46894691f2b88d4c33be6d3af1e12"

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
