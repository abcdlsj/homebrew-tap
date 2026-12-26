# typed: strict
# frozen_string_literal: true

cask "quiet" do
  version "0.8.13"

  on_arm do
    sha256 "339d9ea67749ba82b711c31db7c16970e8654ebb2135e87613e0bc35bb18c166"

    url "https://github.com/abcdlsj/quiet/releases/download/v#{version}/Quiet_v#{version}_macos_arm64.dmg"
  end
  on_intel do
    sha256 "38ef8f866d3073d4d1b5c123686efd4b0fe67c828662a99685a2fc9e18bc8428"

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
