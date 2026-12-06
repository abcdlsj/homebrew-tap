# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.0"

  on_arm do
    sha256 "47182ac9854eead79ac03345f24e7d4460ba48576d0d7e181e137bf5e53a1f39"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end

  on_intel do
    sha256 "5c484a6fd9d8e59f3c105aa8b1644bbee5c90aff6727c1cc29442ae0cf0eb925"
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
