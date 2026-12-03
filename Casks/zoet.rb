# typed: strict
# frozen_string_literal: true

cask "zoet" do
  version "0.6.1"
  sha256 "03f5845dae2683e1d8cd1ccf849c5d2553a6c4db554268b34af45662e2bd0c11"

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
