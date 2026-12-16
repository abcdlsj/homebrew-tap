# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.10"

  on_arm do
    sha256 "3a5b169601d1ca22bb73fe4cde0a18a5bd5736f3a8d2bb51e76584050898b4f5"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "25f794bb6a3e75903ddecc8104c871736582df9806c0013f346867bf63bf148e"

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
