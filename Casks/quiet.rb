# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.11"

  on_arm do
    sha256 "c522a30a08bc27846edfa18bf0de433191ceeae9318556b29c35f581395ddfe6"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "fad61e4cb9d02c3ad3059496a8b0d1b7cd870d2136d2ce50c8bb33f1cabb64f0"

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
