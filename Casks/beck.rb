# typed: strict
# frozen_string_literal: true

cask "beck" do
  version "0.4.16"
  sha256 "a4d69e8a885fdcbef28be3ad6be372ed95a6397bc5ede1c34fd6b8e7ae1aef2c"

  url "https://github.com/abcdlsj/beck/releases/download/v#{version}/Beck-v#{version}-aarch64.dmg"
  name "Beck"
  desc "Local-first keyboard command palette"
  homepage "https://github.com/abcdlsj/beck"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Beck.app"

  zap trash: [
    "~/Library/Application Support/dev.beck.launcher",
    "~/Library/Caches/dev.beck.launcher",
    "~/Library/Preferences/dev.beck.launcher.plist",
    "~/Library/Saved Application State/dev.beck.launcher.savedState",
  ]

  caveats <<~EOS
    Beck drives other apps through keyboard events and Accessibility:
    System Settings → Privacy & Security → Accessibility → enable Beck.
  EOS
end
