# typed: strict
# frozen_string_literal: true

cask "gauge" do
  version "0.9.12"
  sha256 "976b1bb158ee8e20a0c7b6255716548758ce37317cbe4ac5d02c174ebfeb2e4e"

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
