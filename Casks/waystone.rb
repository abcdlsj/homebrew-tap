# typed: strict
# frozen_string_literal: true

cask "waystone" do
  version "0.1.8"
  sha256 "cdc5cb18e4345e7dfa561781bc8ec26f383b00774d244045ea1608de986394ae"

  url "https://github.com/abcdlsj/Waystone/releases/download/v#{version}/Waystone-#{version}-aarch64.dmg"
  name "Waystone"
  desc "Remote desktop controller with WebRTC port forwarding"
  homepage "https://github.com/abcdlsj/Waystone"

  depends_on arch: :arm64
  depends_on :macos

  app "Waystone.app"

  zap trash: [
    "~/Library/Application Support/dev.waystone.desktop",
    "~/Library/Caches/dev.waystone.desktop",
    "~/Library/Preferences/dev.waystone.desktop.plist",
    "~/Library/Saved Application State/dev.waystone.desktop.savedState",
  ]
end
