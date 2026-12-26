cask "aorta" do
  version "0.1.0"
  sha256 "a598a41b5a51acf0586257f43f9a44633b51a9366d7d4f0a901a2ac373de5181"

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
    Aorta has no certificate from Apple yet, so macOS stops it once. Run `aorta start`, click Done, then:
      System Settings > Privacy & Security > Open Anyway
    Then allow Aorta under Accessibility (macOS 27 has another name for it), and run: aorta restart

    Never take the permission away while Aorta runs. Quit it first: aorta quit
  EOS
end
