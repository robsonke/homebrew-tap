cask "assistbar" do
  version "1.0"
  sha256 "36db85bce75dbedea89d1de606fadd82866c40344652c89b11eceb786c0d70ae"

  url "https://github.com/robsonke/AssistBar/releases/download/v#{version}/AssistBar-#{version}.zip"
  name "AssistBar"
  desc "Menu bar voice satellite for Home Assistant's Assist"
  homepage "https://github.com/robsonke/AssistBar"

  depends_on macos: ">= :sonoma"

  app "AssistBar.app"

  # The app is not notarized, so drop the quarantine flag that would make Gatekeeper block it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AssistBar.app"]
  end

  zap trash: "~/Library/Preferences/nl.tigrou.AssistBar.plist"
end
