# typed: strict
# frozen_string_literal: true

cask "zoet" do
  version "0.6.7"
  sha256 "7e2ddede7b80de60522f9c80b2a314e92e196a32cfd20bf301d817fb5378e6c9"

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
