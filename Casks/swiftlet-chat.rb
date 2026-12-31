cask "swiftlet-chat" do
  version "0.2.0"
  sha256 "15adb70ce306b47e67b44616e4c0ce7703335f1f01abf38e26eb75c246513588"

  url "https://github.com/leonickson1/Swiftlet/releases/download/v#{version}/Swiftlet-Chat-#{version}.zip"
  name "Swiftlet Chat"
  desc "Chat app that runs local models with swiftlet-server"
  homepage "https://github.com/leonickson1/Swiftlet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "leonickson1/tap/swiftlet"
  depends_on macos: :tahoe

  app "Swiftlet Chat.app"

  # The app is ad-hoc signed and not notarized. Clearing the download
  # quarantine lets it open without a Gatekeeper prompt.
  postflight_steps do
    if_path_exists "{{appdir}}/Swiftlet Chat.app" do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Swiftlet Chat.app"]
    end
  end

  uninstall quit: "io.github.leonickson1.SwiftletChat"

  zap trash: [
    "~/Library/Application Support/Swiftlet Chat",
    "~/Library/Preferences/io.github.leonickson1.SwiftletChat.plist",
  ]
end
