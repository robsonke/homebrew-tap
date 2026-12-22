cask "assistbar" do
  version "1.1"
  sha256 "3e7ca468b8e99c630c5a652e5822d749f8e53773af79d6203340955a690eae0b"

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
