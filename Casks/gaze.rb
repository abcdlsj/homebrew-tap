# typed: strict
# frozen_string_literal: true

cask "gaze" do
  version "0.4.3"
  sha256 "a436deda11f995c6fccb940213790e2b59c5bf844af1075b3b8ee237104b0b92"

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
