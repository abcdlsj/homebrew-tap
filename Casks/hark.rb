# typed: strict
# frozen_string_literal: true

cask "hark" do
  version "0.2.7"

  sha256 "ae686dfaa5cee1a2494b40ed69b4a1722531b366b8bffafcc5961681a71371ef"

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
