# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.8"

  on_arm do
    sha256 "ca1d6e285f5469bd92972df71c4c96bfd714e7ea3d9e293f3f4c1410d3bd56df"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "c236112c62a8033f6632c310a3c8a15709ebdb0878a79a7490a238ec0da7ab0c"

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
