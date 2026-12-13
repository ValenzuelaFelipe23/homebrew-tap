# Receta de Homebrew para Pinza. La completa y publica el workflow
# .github/workflows/pinza-release.yml en el repo valenzuelafelipe23/homebrew-tap.
cask "pinza" do
  version "0.1.0"
  sha256 "d3962ded50a2239c6f8dd6923aa45ca25aa7079a0e0d4d1e3205cc04803f67e8"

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
