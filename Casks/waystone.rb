# typed: strict
# frozen_string_literal: true

cask "waystone" do
  version "0.1.4"
  sha256 "5edb9fdaa8c8dd973d0c8102bb09bc6f26409cee1858caa4f2fcde1804c9ff2c"

  url "https://github.com/abcdlsj/Waystone/releases/download/v#{version}/Waystone-#{version}-aarch64.dmg"
  name "Waystone"
  desc "Remote desktop controller with WebRTC port forwarding"
  homepage "https://github.com/abcdlsj/Waystone"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Waystone.app"

  zap trash: [
    "~/Library/Application Support/dev.waystone.desktop",
    "~/Library/Caches/dev.waystone.desktop",
    "~/Library/Preferences/dev.waystone.desktop.plist",
    "~/Library/Saved Application State/dev.waystone.desktop.savedState",
  ]
end
