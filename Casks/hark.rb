# typed: strict
# frozen_string_literal: true

cask "hark" do
  version "0.3.1"
  sha256 "85e363573612ba4dce0e4c027fa396f035aa5a69e43c4c98bbe88cde315d7e01"

  url "https://github.com/abcdlsj/hark/releases/download/v#{version}/hark_#{version}_darwin_universal.dmg"
  name "Hark"
  desc "Local-first API workbench for humans and agents"
  homepage "https://github.com/abcdlsj/hark"

  depends_on macos: :monterey

  app "Hark.app"

  zap trash: [
    "~/Library/Application Support/com.abcdlsj.hark",
    "~/Library/Caches/com.abcdlsj.hark",
    "~/Library/HTTPStorages/com.abcdlsj.hark",
    "~/Library/Preferences/com.abcdlsj.hark.plist",
    "~/Library/Saved Application State/com.abcdlsj.hark.savedState",
    "~/Library/WebKit/com.abcdlsj.hark",
  ]
end
