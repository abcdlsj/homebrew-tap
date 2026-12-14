# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.9"

  on_arm do
    sha256 "8c7616e5898735ddc516e0b407b6bc6b279245e6105d52cc5c242846becc09a0"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "a68bff0b5a3805ad32b46f824c1b82c05ce0c698b0069b6a496bd32f9ad79202"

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
