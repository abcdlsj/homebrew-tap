# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.7"

  on_arm do
    sha256 "26dedf8d36f206d0f9d7be419bc5b87333bc3d95eb46ada1b932a5d83a1ba6fb"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "45b3788a12ee4573cc5939c0267811d90656cf2ac54ec888af469a366e3e8aeb"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_x64.dmg"
  end

  name "Quiet"
  desc "Local-first personal writing and knowledge system"
  homepage "https://github.com/abcdlsj/quiet"

  depends_on :macos

  app "Quiet.app"

  zap trash: [
    "~/Library/Application Support/app.quiet.desktop",
    "~/Library/Caches/app.quiet.desktop",
    "~/Library/Preferences/app.quiet.desktop.plist",
    "~/Library/Saved Application State/app.quiet.desktop.savedState",
  ]
end
