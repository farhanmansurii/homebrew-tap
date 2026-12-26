cask "aorta" do
  version "0.1.3"
  sha256 "782ed1b6bd16fa3f165ce6139b7eeb68e5f8e1f6dd5eb088df0e87c825e68fa9"

  url "https://github.com/farhanmansurii/aorta/releases/download/v#{version}/Aorta-#{version}.zip"
  name "Aorta"
  desc "Window switcher with a music player and widgets"
  homepage "https://github.com/farhanmansurii/aorta"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Aorta.app"
  command_wrapper "aorta", content: <<~SH
    #!/bin/bash
    exec /bin/bash "#{appdir}/Aorta.app/Contents/Resources/aorta-command.sh" "$@"
  SH

  # Aorta has to end before its program is replaced, so that Cmd+Tab goes back to macOS. `quit:` would do the same, but
  # macOS then asks if Terminal may control other apps.
  uninstall signal:     [
              ["TERM", "dev.aorta.switcher"],
              ["KILL", "dev.aorta.switcher"],
            ],
            on_upgrade: :signal

  zap trash: "~/Library/Preferences/dev.aorta.switcher.plist"

  caveats <<~EOS
    Homebrew may not open apps, so Aorta is closed now, also after an upgrade. Open it with:
      aorta start

    Aorta has no certificate from Apple yet, so macOS may stop it once. Click Done, not Move to Trash, then:
      System Settings > Privacy & Security > Open Anyway
    Aorta then shows what else it needs.

    Never take its permission away while it runs. Quit it first: aorta quit
  EOS
end
