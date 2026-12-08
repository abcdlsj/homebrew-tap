# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.4"

  on_arm do
    sha256 "0c8ae8c83cab4f7dac62ac108d274a52e7360f3bf3605de9400ca4b77b4d183d"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end

  on_intel do
    sha256 "28e453a9d51c99f1ea1758f42c0b9a06d19282110fbc15fa5d0ce1efd3d80200"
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
