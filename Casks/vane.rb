# typed: strict
# frozen_string_literal: true

cask "vane" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "5b6e5db4e96ee4571e885da3056ae194618e06a1544fbc901aa04b1875d8f1a5",
         intel: "d4f747539c66be6deb64a69f92d46bf07f054f55f8305173c034d2c67969d7bf"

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
