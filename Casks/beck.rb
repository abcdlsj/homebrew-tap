# typed: strict
# frozen_string_literal: true

cask "beck" do
  version "0.4.8"
  sha256 "956b6cb28d4c0df0cd52929207bd1cd1306e59e8754df1b3a9d16d34e1bf146a"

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
