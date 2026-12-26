# frozen_string_literal: true

cask "bloody-display" do
  version "0.1.0"
  sha256 "dc7bd21880793f067dd863d26658cdb0b19378ee77fd8a7cbcb7500941d4a297"

  url "https://github.com/Said-MZ/bloody-display/releases/download/v#{version}/BloodyDisplay.zip"
  name "Bloody Display"
  desc "Display manager in the menu bar"
  homepage "https://github.com/Said-MZ/bloody-display"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bloody Display.app"

  # The app is not notarized, so macOS would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bloody Display.app"]
  end

  uninstall quit: "io.github.said-mz.bloody-display"

  zap trash: "~/Library/Application Support/Bloody Display"

  caveats <<~EOS
    The app is not notarized by Apple. This cask removed the quarantine mark, so that macOS opens it.
    For the brightness and volume keys, allow the app in Accessibility. macOS can ask again after an update.
  EOS
end
