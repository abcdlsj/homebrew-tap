# typed: strict
# frozen_string_literal: true

cask "eave" do
  version "0.4.1"
  sha256 "a3028a66f2dbcaed9dccb60af8422005af2766df088282e1895a124f74f24846"

  url "https://github.com/abcdlsj/eave/releases/download/v#{version}/eave_#{version}_darwin_universal.dmg"
  name "Eave"
  desc "Native menu bar manager with Notch integration"
  homepage "https://github.com/abcdlsj/eave"

  depends_on macos: :sequoia

  app "Eave.app"

  zap trash: [
    "~/Library/Caches/com.abcdlsj.eave",
    "~/Library/HTTPStorages/com.abcdlsj.eave",
    "~/Library/Preferences/com.abcdlsj.eave.plist",
    "~/Library/Saved Application State/com.abcdlsj.eave.savedState",
  ]

  caveats <<~EOS
    Eave manages other apps' menu bar items, so it needs Accessibility access:
    System Settings → Privacy & Security → Accessibility → enable Eave.
  EOS
end
