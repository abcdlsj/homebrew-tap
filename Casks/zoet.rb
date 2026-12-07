# typed: strict
# frozen_string_literal: true

cask "zoet" do
  version "0.6.3"
  sha256 "f00826543bc42c3e8f9ab21654362b398c507389508ad14fbea9e645e99f888d"

  url "https://github.com/abcdlsj/zoet/releases/download/v#{version}/Zoet_#{version}_aarch64.dmg"
  name "Zoet"
  desc "Modular video player built with Tauri v2 and libmpv"
  homepage "https://github.com/abcdlsj/zoet"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Zoet.app"

  zap trash: [
    "~/Library/Application Support/app.zoet.player",
    "~/Library/Caches/app.zoet.player",
    "~/Library/Preferences/app.zoet.player.plist",
    "~/Library/Saved Application State/app.zoet.player.savedState",
  ]
end
