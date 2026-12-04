# typed: strict
# frozen_string_literal: true

cask "waystone" do
  version "0.1.3"
  sha256 "e1c8d72f504c20bae5dca06f271c72ac431601fd2c94883ab6d0cac91eefe3a5"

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
