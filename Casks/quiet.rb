# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.14"

  on_arm do
    sha256 "820915b12cc432047d9dc3027d7737e8b2b313f8837c83c6cc1c7e27fa6b1b18"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "fcd156e4f238163b8bbaef3638e58ea3f5b6c92bbc6f840812c8ad86e619dcf4"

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
