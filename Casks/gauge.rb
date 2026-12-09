# typed: strict
# frozen_string_literal: true

cask "gauge" do
  version "0.9.15"
  sha256 "9bcca269066af89c6650090269a4f8dcb4563c2496ddbe522a560b2f56d23ba3"

  url "https://github.com/abcdlsj/gauge/releases/download/v#{version}/Gauge-#{version}-macos-universal.dmg"
  name "Gauge"
  desc "Menu bar dashboard for Gemini and Google Cloud quota and spend"
  homepage "https://github.com/abcdlsj/gauge"

  depends_on macos: :ventura

  app "Gauge.app"

  zap trash: [
    "~/Library/Application Support/Gauge",
    "~/Library/Caches/Gauge",
    "~/Library/Preferences/com.abcdlsj.gauge.plist",
    "~/Library/Saved Application State/com.abcdlsj.gauge.savedState",
  ]
end
