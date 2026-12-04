# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.6.0"

  on_arm do
    sha256 "c2b8ae7ccd9770f48f3c4d1787de0de4850c919aad66bb2a7a92f614bf9dfa27"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end

  on_intel do
    sha256 "6280ede7a2f5a486e668f5f4ce32d2420d4fd06d6f48ff8044f67cb6eb9c60dd"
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
