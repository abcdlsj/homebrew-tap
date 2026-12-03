# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.5.12"

  on_arm do
    sha256 "f4e6dac827cfb2ac0f52e13c8acebabd984b23f26d325d8e01113f009b196799"
    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end

  on_intel do
    sha256 "df83ab3ec87ab0fc68ee0de9bfb4abb2e61c51656fdc793fd96061ae1af69dd9"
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
