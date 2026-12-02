# typed: strict
# frozen_string_literal: true

cask "hark" do
  version "0.2.5"

  sha256 "1bebe7ae4ebb2cfb840d3c45791f882e2379793888b9a139f859e781893bdf5d"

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
