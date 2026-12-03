# typed: strict
# frozen_string_literal: true

cask "beck" do
  version "0.4.7"
  sha256 "41c35d700d83ae602160f613b1761b00cf09ddd46a7ff1afea6f56ffd31e888e"

  url "https://github.com/abcdlsj/beck/releases/download/v#{version}/Beck-v#{version}-aarch64.dmg"
  name "Beck"
  desc "Local-first keyboard command palette for macOS"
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
