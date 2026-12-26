cask "aorta" do
  version "0.1.1"
  sha256 "574bb839d6b0cc441882cf9ecdf94779af9760544583033b59f6aa68b9abca63"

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

  # Shows the permissions at the first install, and brings Cmd+Tab back after an upgrade.
  postflight_steps do
    run "/usr/bin/open", args: ["{{appdir}}/Aorta.app"], must_succeed: false
  end

  # Aorta has to end before its program is replaced, so that Cmd+Tab goes back to macOS. `quit:` would do the same, but
  # macOS then asks if Terminal may control other apps.
  uninstall signal:     [
              ["TERM", "dev.aorta.switcher"],
              ["KILL", "dev.aorta.switcher"],
            ],
            on_upgrade: :signal

  zap trash: "~/Library/Preferences/dev.aorta.switcher.plist"

  caveats <<~EOS
    Aorta has no certificate from Apple yet, so macOS stops it once. Click Done, not Move to Trash, then:
      System Settings > Privacy & Security > Open Anyway
    Aorta then shows what else it needs. If it is not open: aorta start

    Never take its permission away while it runs. Quit it first: aorta quit
  EOS
end
