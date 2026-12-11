# typed: strict
# frozen_string_literal: true

cask "lull" do
  version "0.4.8"
  sha256 "7a476b277f263ae1eaa6fe8a2bae03947cb1fc87ab5682433b632aba281a07cd"

  url "https://github.com/abcdlsj/lull/releases/download/v#{version}/Lull-v#{version}-aarch64.dmg"
  name "Lull"
  desc "Eye-care companion that dims and warms your screen on a rhythm"
  homepage "https://github.com/abcdlsj/lull"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Lull.app"

  zap trash: [
    "~/Library/Application Support/dev.abcdlsj.lull",
    "~/Library/Caches/dev.abcdlsj.lull",
    "~/Library/Preferences/dev.abcdlsj.lull.plist",
    "~/Library/Saved Application State/dev.abcdlsj.lull.savedState",
  ]
end
