# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.12"

  on_arm do
    sha256 "54a65f91cfc24c16d010f00f577f21d17b75c0ac0be93d17a71f63cc89c30c61"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "f655ce433f43434c1d8a74fbfd116c80b13daa9c1bd840fc376fff4deee772db"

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
