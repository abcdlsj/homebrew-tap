# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.3"

  on_arm do
    sha256 "81282b147658480ff07cda13676864f99f05cd80d712617730ac8ce02727c4d4"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end

  on_intel do
    sha256 "86f803ac8673de73aaf47dd1299cfa7e326af15c2a9c5b460113afa12eaa176a"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_x64.dmg"
  end

  name "Quiet"
  desc "Local-first personal writing and knowledge system"
  homepage "https://github.com/abcdlsj/quiet"

  depends_on macos: :ventura

  app "Quiet.app"

  zap trash: [
    "~/Library/Application Support/app.quiet.desktop",
    "~/Library/Caches/app.quiet.desktop",
    "~/Library/Preferences/app.quiet.desktop.plist",
    "~/Library/Saved Application State/app.quiet.desktop.savedState",
  ]
end
