cask "swiftlet-chat" do
  version "0.2.0"
  sha256 "18bbe8c98f27e6a069899b9515dba30c8bf7d4388526ecd15ee4a7ba573f1ea9"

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
