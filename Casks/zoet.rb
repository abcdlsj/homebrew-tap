# typed: strict
# frozen_string_literal: true

cask "zoet" do
  version "0.6.4"
  sha256 "a1de1c6ec0c238ac4880f6cd9c37fc4792063ca0991bd3ed019dfd69546fa0b4"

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
