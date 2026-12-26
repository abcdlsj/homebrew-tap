# typed: strict
# frozen_string_literal: true

cask "vane" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "532bada4e7ea0301fdde7c67f4fc1c5352e8bd255ed64018152e21908ddef932",
         intel: "3aeaa043685c4f02f34bd52d31c87d3f2d2ba54c032c2247cdf46f576eb0723a"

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
