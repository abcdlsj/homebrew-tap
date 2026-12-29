# typed: strict
# frozen_string_literal: true

cask "vane" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "123f4e25df2bb47f9c83ba308cb648868eab44018935a157714a9b9d4195cf16",
         intel: "0a893ddb030221d5d5552eaa5efe919a21bbd500f9ec0941ccc616ed1da2443c"

  url "https://github.com/abcdlsj/vane/releases/download/v#{version}/Vane_v#{version}_macos_#{arch}.dmg"
  name "Vane"
  desc "Calm, observable network routing console powered by sing-box"
  homepage "https://github.com/abcdlsj/vane"

  depends_on macos: :ventura

  app "Vane.app"

  zap trash: [
    "~/Library/Application Support/vane",
    "~/Library/Caches/Vane",
    "~/Library/HTTPStorages/com.abcdlsj.vane",
    "~/Library/Preferences/com.abcdlsj.vane.plist",
    "~/Library/Saved Application State/com.abcdlsj.vane.savedState",
    "~/Library/WebKit/com.abcdlsj.vane",
  ]
end
