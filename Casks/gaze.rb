# typed: strict
# frozen_string_literal: true

cask "gaze" do
  version "0.4.4"
  sha256 "5b2b0c11ca3c9017e748c4048cd0c728b3583f2484c961d5515914a949d1d235"

  url "https://github.com/abcdlsj/gaze/releases/download/v#{version}/gaze_#{version}_darwin_universal.dmg"
  name "Gaze"
  desc "Fast screenshot, scrolling capture and annotation tool"
  homepage "https://github.com/abcdlsj/gaze"

  depends_on macos: :sonoma

  app "Gaze.app"

  zap trash: [
    "~/Library/Application Support/dev.abcdlsj.gaze",
    "~/Library/Caches/dev.abcdlsj.gaze",
    "~/Library/HTTPStorages/dev.abcdlsj.gaze",
    "~/Library/Preferences/dev.abcdlsj.gaze.plist",
    "~/Library/Saved Application State/dev.abcdlsj.gaze.savedState",
    "~/Library/WebKit/dev.abcdlsj.gaze",
  ]
end
