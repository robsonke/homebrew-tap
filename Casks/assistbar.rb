cask "assistbar" do
  version "1.0"
  sha256 "dee1422533d77924bf1fe2f2326e934012ea01be7afa812721ace95d7bbe1073"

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
