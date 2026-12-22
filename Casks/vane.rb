# typed: strict
# frozen_string_literal: true

cask "vane" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "1d58368ac2370a229b82af707d7f48c9adb14fc562c45352517be01eecef4636",
         intel: "5f662d83188564b1e3c43ee94bdddbf4d5a70c448ea792522cd48fc8f57cd4f8"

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
