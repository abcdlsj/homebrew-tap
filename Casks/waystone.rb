# typed: strict
# frozen_string_literal: true

cask "waystone" do
  version "0.1.5"
  sha256 "b960c1dce89f43282750a94b53d29dea23948308fc9c1d0c38f2a505bf6670c1"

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
