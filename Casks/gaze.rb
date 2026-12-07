# typed: strict
# frozen_string_literal: true

cask "gaze" do
  version "0.3.2"

  sha256 "a935a5b6efa5ff288d390e98940b5ea7b1f62e4f09c37e75b9854596e4c14d86"

  url "https://github.com/abcdlsj/gaze/releases/download/v#{version}/gaze_#{version}_darwin_universal.dmg"
  name "Gaze"
  desc "Fast screenshot, scrolling capture and annotation for macOS and Windows"
  homepage "https://github.com/abcdlsj/gaze"

  depends_on macos: :monterey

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
