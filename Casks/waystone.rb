# typed: strict
# frozen_string_literal: true

cask "waystone" do
  version "0.1.7"
  sha256 "cb2c2b9d29bf3a71e1d269e0d97a19b809394866530e52348987e901a4bb58d6"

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
